import { Book, Category, Profile, UserRole } from '../types/database';
import { catalogService } from './catalogService';
import { featuredBooksService } from './featuredBooksService';
import {
  batchResolveAvatarUrls,
  batchResolveBookCoverUrls,
  clearPersistentMediaBlobCache,
  clearVolatileMediaCaches,
  getPreferBlobUrl
} from '../lib/mediaPreloadCache';

function readActiveReadingBookIds(userId: string): string[] {
  try {
    if (typeof localStorage === 'undefined') return [];
    const raw = localStorage.getItem(`maktabah_active_readings_${userId.trim()}`);
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed.filter((id): id is string => typeof id === 'string') : [];
  } catch {
    return [];
  }
}

export interface MemberWarmupSnapshot {
  userId: string;
  books: Book[];
  totalDiscoverCount: number;
  allPublishedBooks: Book[];
  publishedBookIds: string[];
  categories: (Category & { book_count?: number })[];
  libraryBookIds: string[];
  favouriteBookIds: string[];
  libraryBooks: Book[];
  favouriteBooks: Book[];
  coverUrlMap: Record<string, string>;
  warmedAt: number;
}

export interface LibrarianBooksWarmupSnapshot {
  userId: string;
  books: Book[];
  totalCount: number;
  categories: (Category & { book_count?: number })[];
  coverUrlMap: Record<string, string>;
  warmedAt: number;
}

export interface LibrarianMembersWarmupSnapshot {
  userId: string;
  members: Profile[];
  totalCount: number;
  avatarUrlMap: Record<string, string>;
  warmedAt: number;
}

const PREFETCH_TTL_MS = 3 * 60 * 1000; // 3 menit agar navigasi awal instan lalu tetap sinkron

let activeSessionGeneration = 0;
let activeSessionUserId: string | null = null;

const memberSnapshots = new Map<string, MemberWarmupSnapshot>();
const librarianBooksSnapshots = new Map<string, LibrarianBooksWarmupSnapshot>();
const librarianMembersSnapshots = new Map<string, LibrarianMembersWarmupSnapshot>();
const inflightWarmups = new Map<string, Promise<void>>();

function isGenerationValid(gen: number, userId: string): boolean {
  return gen === activeSessionGeneration && activeSessionUserId === userId;
}

function isFresh(warmedAt?: number): boolean {
  return Boolean(warmedAt && Date.now() - warmedAt < PREFETCH_TTL_MS);
}

export function getMemberWarmupSnapshot(userId?: string | null): MemberWarmupSnapshot | null {
  if (!userId) return null;
  const snap = memberSnapshots.get(userId);
  if (!snap || !isFresh(snap.warmedAt)) return null;
  return snap;
}

export function getLibrarianBooksWarmupSnapshot(userId?: string | null): LibrarianBooksWarmupSnapshot | null {
  if (!userId) return null;
  const snap = librarianBooksSnapshots.get(userId);
  if (!snap || !isFresh(snap.warmedAt)) return null;
  return snap;
}

export function getLibrarianMembersWarmupSnapshot(userId?: string | null): LibrarianMembersWarmupSnapshot | null {
  if (!userId) return null;
  const snap = librarianMembersSnapshots.get(userId);
  if (!snap || !isFresh(snap.warmedAt)) return null;
  return snap;
}

export function invalidateCatalogPrefetchCache(userId?: string | null): void {
  if (userId) {
    memberSnapshots.delete(userId);
    librarianBooksSnapshots.delete(userId);
    return;
  }
  memberSnapshots.clear();
  librarianBooksSnapshots.clear();
}

export function invalidateMembersPrefetchCache(userId?: string | null): void {
  if (userId) {
    librarianMembersSnapshots.delete(userId);
    return;
  }
  librarianMembersSnapshots.clear();
}

export function clearSessionWarmup(
  userId?: string | null,
  options?: { clearPersistentMedia?: boolean }
): void {
  activeSessionGeneration += 1;
  activeSessionUserId = null;
  if (userId) {
    memberSnapshots.delete(userId);
    librarianBooksSnapshots.delete(userId);
    librarianMembersSnapshots.delete(userId);
    inflightWarmups.delete(`${userId}:member`);
    inflightWarmups.delete(`${userId}:librarian`);
  } else {
    memberSnapshots.clear();
    librarianBooksSnapshots.clear();
    librarianMembersSnapshots.clear();
    inflightWarmups.clear();
  }
  clearVolatileMediaCaches();
  if (options?.clearPersistentMedia) {
    void clearPersistentMediaBlobCache();
  }
}

export function waitForActiveWarmup(userId?: string | null, role?: UserRole | null): Promise<void> {
  if (!userId || !role) return Promise.resolve();
  return inflightWarmups.get(`${userId}:${role}`) || Promise.resolve();
}

export async function startSessionMediaWarmup(params: {
  userId?: string | null;
  role?: UserRole | null;
  avatarPath?: string | null;
  waitForPixels?: boolean;
}): Promise<void> {
  const { userId, role, avatarPath, waitForPixels = true } = params;
  if (!userId || !role) return;

  if (activeSessionUserId !== userId) {
    activeSessionGeneration += 1;
    activeSessionUserId = userId;
  }
  const gen = activeSessionGeneration;
  const key = `${userId}:${role}`;

  const existing = inflightWarmups.get(key);
  if (existing) {
    return existing;
  }

  const runWarmup = async () => {
    try {
      // 1. Cek L2 IndexedDB atau batch-sign avatar pengguna sendiri (hanya 1 avatar terlihat di sidebar)
      const selfAvatarPromise = avatarPath
        ? batchResolveAvatarUrls([avatarPath], { waitForPixels: Boolean(waitForPixels) })
        : Promise.resolve({});

      if (role === 'member') {
        // Hanya muat Halaman 1 katalog (12 item slim) + ID terbit + kategori + ID koleksi pribadi
        const [
          ,
          page1Res,
          publishedIdsRes,
          catRes,
          colRes
        ] = await Promise.all([
          selfAvatarPromise,
          catalogService.getBooks({
            status: 'published',
            page: 1,
            pageSize: 12,
            sortBy: 'newest',
            slim: true
          }),
          catalogService.getPublishedBookIds(),
          catalogService.getCategoriesWithBookCounts('published'),
          catalogService.getUserCollections(userId)
        ]);

        if (!isGenerationValid(gen, userId)) return;

        // Jangan pernah menyimpan snapshot kosong atau gagal ke cache agar UI tetap melakukan fetch langsung
        if (page1Res.error) {
          return;
        }

        const page1Books = page1Res.books || [];
        const totalDiscoverCount = page1Res.count || page1Books.length;

        if (page1Books.length === 0) {
          return;
        }

        const activeReadingSet = new Set(readActiveReadingBookIds(userId));
        const activeReadingBooks = page1Books.filter((b) => activeReadingSet.has(b.id));
        const visibleCoverPaths = Array.from(
          new Set(
            [...activeReadingBooks, ...page1Books]
              .slice(0, 12)
              .map((b) => b.cover_path)
              .filter((p): p is string => Boolean(p))
          )
        );

        // Hanya hidrasi L2 IndexedDB / sign URL sampul halaman pertama (tanpa preload massal 500 buku)
        const signedCoverMap =
          visibleCoverPaths.length > 0
            ? await batchResolveBookCoverUrls(visibleCoverPaths, { waitForPixels: false })
            : {};
        if (!isGenerationValid(gen, userId)) return;

        const coverUrlMap: Record<string, string> = {};
        page1Books.forEach((b) => {
          if (b.cover_path && signedCoverMap[b.cover_path]) {
            coverUrlMap[b.id] =
              getPreferBlobUrl(signedCoverMap[b.cover_path]) || signedCoverMap[b.cover_path];
          }
        });

        memberSnapshots.set(userId, {
          userId,
          books: page1Books,
          totalDiscoverCount,
          allPublishedBooks: page1Books,
          publishedBookIds: publishedIdsRes.ids || [],
          categories: catRes.categories || [],
          libraryBookIds: colRes.libraryBookIds || [],
          favouriteBookIds: colRes.favouriteBookIds || [],
          libraryBooks: [],
          favouriteBooks: [],
          coverUrlMap,
          warmedAt: Date.now()
        });
      } else if (role === 'librarian') {
        // Hanya muat Halaman 1 buku (10 item slim) & Halaman 1 anggota (12 item)
        const [, booksPage1Res, catRes, membersPage1Res] = await Promise.all([
          selfAvatarPromise,
          catalogService.getBooks({ status: 'all', page: 1, pageSize: 10, slim: true }),
          catalogService.getCategories(),
          catalogService.getMembers({ page: 1, pageSize: 12 })
        ]);

        if (!isGenerationValid(gen, userId)) return;

        const firstBooks = booksPage1Res.books || [];
        const featuredIdSet = new Set(featuredBooksService.getFeaturedBookIds());
        const visibleCoverPaths = Array.from(
          new Set(
            firstBooks
              .filter((b) => featuredIdSet.has(b.id) || firstBooks.indexOf(b) < 10)
              .map((b) => b.cover_path)
              .filter((p): p is string => Boolean(p))
          )
        );

        const firstMembers = membersPage1Res.members || [];
        const visibleAvatarPaths = Array.from(
          new Set(
            [avatarPath, ...firstMembers.map((m) => m.avatar_path)].filter(
              (p): p is string => Boolean(p)
            )
          )
        );

        const [signedCoverMap, signedAvatarMap] = await Promise.all([
          visibleCoverPaths.length > 0
            ? batchResolveBookCoverUrls(visibleCoverPaths, { waitForPixels: false })
            : Promise.resolve({} as Record<string, string>),
          visibleAvatarPaths.length > 0
            ? batchResolveAvatarUrls(visibleAvatarPaths, { waitForPixels: false })
            : Promise.resolve({} as Record<string, string>)
        ]);

        if (!isGenerationValid(gen, userId)) return;

        const coverUrlMap: Record<string, string> = {};
        firstBooks.forEach((b) => {
          if (b.cover_path && signedCoverMap[b.cover_path]) {
            coverUrlMap[b.id] =
              getPreferBlobUrl(signedCoverMap[b.cover_path]) || signedCoverMap[b.cover_path];
          }
        });

        const avatarUrlMap: Record<string, string> = {};
        Object.entries(signedAvatarMap).forEach(([k, v]) => {
          avatarUrlMap[k] = getPreferBlobUrl(v) || v;
        });

        if (!booksPage1Res.error && firstBooks.length > 0) {
          librarianBooksSnapshots.set(userId, {
            userId,
            books: firstBooks,
            totalCount: booksPage1Res.count || firstBooks.length,
            categories: catRes.categories || [],
            coverUrlMap,
            warmedAt: Date.now()
          });
        }

        if (!membersPage1Res.error && firstMembers.length > 0) {
          librarianMembersSnapshots.set(userId, {
            userId,
            members: firstMembers,
            totalCount: membersPage1Res.count || firstMembers.length,
            avatarUrlMap,
            warmedAt: Date.now()
          });
        }
      } else {
        await selfAvatarPromise;
      }
    } catch {
      // Abaikan kegagalan background warmup agar tidak mengganggu alur login utama
    } finally {
      inflightWarmups.delete(key);
    }
  };

  const p = runWarmup();
  inflightWarmups.set(key, p);
  return p;
}

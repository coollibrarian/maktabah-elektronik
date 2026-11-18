import { Book, Category, Profile, UserRole } from '../types/database';
import { catalogService } from './catalogService';
import { featuredBooksService } from './featuredBooksService';
import {
  batchResolveAvatarUrls,
  batchResolveBookCoverUrls,
  clearAllMediaCaches,
  getPreferBlobUrl,
  preloadImageUrls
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

export function clearSessionWarmup(userId?: string | null): void {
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
  clearAllMediaCaches();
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
      // 1. Segera batch-sign avatar pengguna sendiri lalu unduh pikselnya di latar belakang
      const selfAvatarPromise = avatarPath
        ? batchResolveAvatarUrls([avatarPath], { waitForPixels: false }).then((map) => {
            if (waitForPixels && avatarPath && map[avatarPath]) {
              void preloadImageUrls([map[avatarPath]]);
            }
            return map;
          })
        : Promise.resolve({});

      if (role === 'member') {
        const [
          ,
          allPublishedRes,
          publishedIdsRes,
          catRes,
          colRes,
          libBooksRes,
          favBooksRes
        ] = await Promise.all([
          selfAvatarPromise,
          catalogService.getBooks({ status: 'published', page: 1, pageSize: 100, sortBy: 'newest' }),
          catalogService.getPublishedBookIds(),
          catalogService.getCategoriesWithBookCounts('published'),
          catalogService.getUserCollections(userId),
          catalogService.getSavedLibraryBooks(userId),
          catalogService.getFavouriteBooks(userId)
        ]);

        if (!isGenerationValid(gen, userId)) return;

        // Jangan pernah menyimpan snapshot kosong atau gagal ke cache agar UI tetap melakukan fetch langsung
        if (allPublishedRes.error) {
          return;
        }

        // Jika katalog terbit > 100 buku, lanjutkan prefetch halaman berikutnya di batch ringan
        let allPublishedBooks = allPublishedRes.books || [];
        const totalDiscoverCount = allPublishedRes.count || allPublishedBooks.length;
        if (totalDiscoverCount > allPublishedBooks.length) {
          const extraPages: Promise<{ books: Book[] }>[] = [];
          const maxPrefetchTotal = Math.min(totalDiscoverCount, 500);
          for (let p = 2; (p - 1) * 100 < maxPrefetchTotal; p++) {
            extraPages.push(
              catalogService.getBooks({ status: 'published', page: p, pageSize: 100, sortBy: 'newest' })
            );
          }
          if (extraPages.length > 0) {
            const extraResults = await Promise.all(extraPages);
            if (!isGenerationValid(gen, userId)) return;
            extraResults.forEach((r) => {
              if (r.books?.length) {
                allPublishedBooks = allPublishedBooks.concat(r.books);
              }
            });
          }
        }

        if (allPublishedBooks.length === 0) {
          return;
        }

        const libBooks = libBooksRes.books || [];
        const favBooks = favBooksRes.books || [];
        const activeReadingSet = new Set(readActiveReadingBookIds(userId));
        const activeReadingBooks = allPublishedBooks.filter((b) => activeReadingSet.has(b.id));

        const uniqueCoverPaths = Array.from(
          new Set(
            [...activeReadingBooks, ...allPublishedBooks, ...libBooks, ...favBooks]
              .map((b) => b.cover_path)
              .filter((p): p is string => Boolean(p))
          )
        );

        // Tandatangani seluruh cover dalam 1 batch HTTP tanpa menunda ketersediaan data buku;
        // pengunduhan piksel ke RAM blob berjalan paralel di latar belakang (selama transisi/idle)
        const signedCoverMap = await batchResolveBookCoverUrls(uniqueCoverPaths, { waitForPixels: false });
        if (!isGenerationValid(gen, userId)) return;

        const allKnownBooks = [...allPublishedBooks, ...libBooks, ...favBooks];
        const buildCoverUrlMap = () => {
          const map: Record<string, string> = {};
          allKnownBooks.forEach((b) => {
            if (b.cover_path && signedCoverMap[b.cover_path]) {
              map[b.id] = getPreferBlobUrl(signedCoverMap[b.cover_path]) || signedCoverMap[b.cover_path];
            }
          });
          return map;
        };

        memberSnapshots.set(userId, {
          userId,
          books: allPublishedBooks.slice(0, 12),
          totalDiscoverCount,
          allPublishedBooks,
          publishedBookIds: publishedIdsRes.ids || [],
          categories: catRes.categories || [],
          libraryBookIds: colRes.libraryBookIds || [],
          favouriteBookIds: colRes.favouriteBookIds || [],
          libraryBooks: libBooks,
          favouriteBooks: favBooks,
          coverUrlMap: buildCoverUrlMap(),
          warmedAt: Date.now()
        });

        if (waitForPixels) {
          const orderedUrls = uniqueCoverPaths
            .map((p) => signedCoverMap[p])
            .filter((u): u is string => Boolean(u));
          void preloadImageUrls(orderedUrls).then(() => {
            if (!isGenerationValid(gen, userId)) return;
            const current = memberSnapshots.get(userId);
            if (current) {
              memberSnapshots.set(userId, {
                ...current,
                coverUrlMap: buildCoverUrlMap()
              });
            }
          });
        }
      } else if (role === 'librarian') {
        const [, booksPage1Res, booksMoreRes, catRes, membersPage1Res, membersMoreRes] = await Promise.all([
          selfAvatarPromise,
          catalogService.getBooks({ status: 'all', page: 1, pageSize: 10 }),
          catalogService.getBooks({ status: 'all', page: 2, pageSize: 40 }),
          catalogService.getCategories(),
          catalogService.getMembers({ page: 1, pageSize: 12 }),
          catalogService.getMembers({ page: 2, pageSize: 88 })
        ]);

        if (!isGenerationValid(gen, userId)) return;

        const firstBooks = booksPage1Res.books || [];
        const moreBooks = booksMoreRes.books || [];
        const allKnownLibBooks = [...firstBooks, ...moreBooks];
        const featuredIdSet = new Set(featuredBooksService.getFeaturedBookIds());
        const featuredCoverPaths = Array.from(
          new Set(
            allKnownLibBooks
              .filter((b) => featuredIdSet.has(b.id))
              .map((b) => b.cover_path)
              .filter((p): p is string => Boolean(p))
          )
        );
        const allCoverPaths = Array.from(
          new Set([
            ...featuredCoverPaths,
            ...allKnownLibBooks.map((b) => b.cover_path).filter((p): p is string => Boolean(p))
          ])
        );

        const firstMembers = membersPage1Res.members || [];
        const moreMembers = membersMoreRes.members || [];
        const allAvatarPaths = Array.from(
          new Set(
            [
              avatarPath,
              ...firstMembers.map((m) => m.avatar_path),
              ...moreMembers.map((m) => m.avatar_path)
            ].filter((p): p is string => Boolean(p))
          )
        );

        const [signedCoverMap, signedAvatarMap] = await Promise.all([
          batchResolveBookCoverUrls(allCoverPaths, { waitForPixels: false }),
          batchResolveAvatarUrls(allAvatarPaths, { waitForPixels: false })
        ]);

        if (!isGenerationValid(gen, userId)) return;

        const buildLibrarianCoverMap = () => {
          const map: Record<string, string> = {};
          allKnownLibBooks.forEach((b) => {
            if (b.cover_path && signedCoverMap[b.cover_path]) {
              map[b.id] = getPreferBlobUrl(signedCoverMap[b.cover_path]) || signedCoverMap[b.cover_path];
            }
          });
          return map;
        };

        const buildLibrarianAvatarMap = () => {
          const map: Record<string, string> = {};
          Object.entries(signedAvatarMap).forEach(([k, v]) => {
            map[k] = getPreferBlobUrl(v) || v;
          });
          return map;
        };

        if (!booksPage1Res.error && firstBooks.length > 0) {
          librarianBooksSnapshots.set(userId, {
            userId,
            books: firstBooks,
            totalCount: booksPage1Res.count || firstBooks.length,
            categories: catRes.categories || [],
            coverUrlMap: buildLibrarianCoverMap(),
            warmedAt: Date.now()
          });
        }

        if (!membersPage1Res.error && firstMembers.length > 0) {
          librarianMembersSnapshots.set(userId, {
            userId,
            members: firstMembers,
            totalCount: membersPage1Res.count || firstMembers.length,
            avatarUrlMap: buildLibrarianAvatarMap(),
            warmedAt: Date.now()
          });
        }

        if (waitForPixels) {
          const selfAvatarUrl = avatarPath ? signedAvatarMap[avatarPath] : undefined;
          const remainingCoverPaths = allCoverPaths.filter((p) => !featuredCoverPaths.includes(p));
          const priorityFirst = [
            selfAvatarUrl,
            ...featuredCoverPaths.map((p) => signedCoverMap[p]),
            ...remainingCoverPaths.slice(0, 10).map((p) => signedCoverMap[p]),
            ...allAvatarPaths.slice(0, 13).map((p) => signedAvatarMap[p]),
            ...remainingCoverPaths.slice(10).map((p) => signedCoverMap[p]),
            ...allAvatarPaths.slice(13).map((p) => signedAvatarMap[p])
          ].filter((u): u is string => Boolean(u));

          void preloadImageUrls(priorityFirst).then(() => {
            if (!isGenerationValid(gen, userId)) return;
            const bSnap = librarianBooksSnapshots.get(userId);
            if (bSnap) {
              librarianBooksSnapshots.set(userId, {
                ...bSnap,
                coverUrlMap: buildLibrarianCoverMap()
              });
            }
            const mSnap = librarianMembersSnapshots.get(userId);
            if (mSnap) {
              librarianMembersSnapshots.set(userId, {
                ...mSnap,
                avatarUrlMap: buildLibrarianAvatarMap()
              });
            }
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

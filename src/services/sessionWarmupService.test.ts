import { afterEach, beforeEach, describe, it, mock } from 'node:test';
import assert from 'node:assert/strict';
import { Book, Category, Profile } from '../types/database';
import { catalogService } from './catalogService';
import { clearAllMediaCaches, getSyncCachedAvatarUrl, getSyncCachedCoverUrl } from '../lib/mediaPreloadCache';
import {
  clearSessionWarmup,
  getLibrarianBooksWarmupSnapshot,
  getLibrarianMembersWarmupSnapshot,
  getMemberWarmupSnapshot,
  invalidateCatalogPrefetchCache,
  invalidateMembersPrefetchCache,
  startSessionMediaWarmup
} from './sessionWarmupService';

function createBookFixture(id: string, coverPath: string | null): Book {
  return {
    id,
    title: `Kitab ${id}`,
    author: 'Imam Al-Maktabah',
    publisher: null,
    publication_year: null,
    isbn: null,
    description: null,
    language: 'id',
    page_count: 120,
    category_id: 'c1',
    status: 'published',
    ddc_number: '297',
    ddc_subject_label: 'Islam',
    ddc_status: 'verified',
    ddc_source_name: null,
    ddc_verified_by: null,
    ddc_verified_at: null,
    cover_path: coverPath,
    pdf_path: `ebooks-private/${id}/book.pdf`,
    created_by: null,
    updated_by: null,
    created_at: '2026-10-01T00:00:00.000Z',
    updated_at: '2026-10-01T00:00:00.000Z',
    deleted_at: null
  };
}

function createProfileFixture(id: string, avatarPath: string | null): Profile {
  return {
    id,
    email: `${id}@maktabah.local`,
    display_name: `Member ${id}`,
    role: 'member',
    avatar_path: avatarPath,
    created_at: '2026-10-01T00:00:00.000Z',
    updated_at: '2026-10-01T00:00:00.000Z'
  };
}

describe('sessionWarmupService', () => {
  beforeEach(() => {
    clearSessionWarmup();
    clearAllMediaCaches();
  });

  afterEach(() => {
    mock.restoreAll();
    clearSessionWarmup();
    clearAllMediaCaches();
  });

  it('warms up member catalog, collections, user avatar, and book covers in a single batch and clears on logout', async () => {
    const books = [
      createBookFixture('b1', 'b1/cover.jpg'),
      createBookFixture('b2', 'b2/cover.png'),
      createBookFixture('b3', null)
    ];
    const categories: (Category & { book_count?: number })[] = [
      {
        id: 'c1',
        name: 'Fiqih',
        slug: 'fiqih',
        description: null,
        ddc_class_code: '297',
        parent_id: null,
        created_at: '2026-10-01T00:00:00.000Z',
        updated_at: '2026-10-01T00:00:00.000Z',
        book_count: 3
      }
    ];

    const batchCalls: Array<{ bucket: string; paths: string[] }> = [];

    mock.method(catalogService, 'getBooks', async () => ({ books, count: books.length }));
    mock.method(catalogService, 'getPublishedBookIds', async () => ({ ids: ['b1', 'b2', 'b3'] }));
    mock.method(catalogService, 'getCategoriesWithBookCounts', async () => ({ categories }));
    mock.method(catalogService, 'getUserCollections', async () => ({
      libraryBookIds: ['b1'],
      favouriteBookIds: ['b2']
    }));
    mock.method(catalogService, 'getSavedLibraryBooks', async () => ({ books: [books[0]] }));
    mock.method(catalogService, 'getFavouriteBooks', async () => ({ books: [books[1]] }));
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        batchCalls.push({ bucket, paths: cleanPaths });
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${bucket}/${p}`]));
      }
    );

    await startSessionMediaWarmup({
      userId: 'user-member-1',
      role: 'member',
      avatarPath: 'user-member-1/avatar.jpg',
      waitForPixels: true
    });

    const snap = getMemberWarmupSnapshot('user-member-1');
    assert.ok(snap);
    assert.equal(snap.allPublishedBooks.length, 3);
    assert.equal(snap.totalDiscoverCount, 3);
    assert.deepEqual(snap.libraryBookIds, ['b1']);
    assert.deepEqual(snap.favouriteBookIds, ['b2']);
    assert.equal(snap.coverUrlMap['b1'], 'https://signed.local/book-covers/b1/cover.jpg');
    assert.equal(getSyncCachedCoverUrl('b2/cover.png'), 'https://signed.local/book-covers/b2/cover.png');
    assert.equal(getSyncCachedAvatarUrl('user-member-1/avatar.jpg'), 'https://signed.local/avatars/user-member-1/avatar.jpg');
    assert.equal(batchCalls.some((c) => c.bucket === 'book-covers' && c.paths.length === 2), true);

    invalidateCatalogPrefetchCache('user-member-1');
    assert.equal(getMemberWarmupSnapshot('user-member-1'), null);

    clearSessionWarmup('user-member-1');
    assert.equal(getSyncCachedCoverUrl('b1/cover.jpg'), null);
    assert.equal(getSyncCachedAvatarUrl('user-member-1/avatar.jpg'), null);
  });

  it('warms up librarian books and member directory avatars, and drops stale warmup results on logout race', async () => {
    const librarianBooks = [createBookFixture('lb1', 'lb1/cover.jpg')];
    const directoryMembers = [
      createProfileFixture('m1', 'm1/photo.jpg'),
      createProfileFixture('m2', 'm2/photo.png')
    ];

    let releaseBooks!: () => void;
    const booksBarrier = new Promise<void>((resolve) => {
      releaseBooks = resolve;
    });

    mock.method(catalogService, 'getBooks', async () => {
      await booksBarrier;
      return { books: librarianBooks, count: 1 };
    });
    mock.method(catalogService, 'getCategories', async () => ({ categories: [] }));
    mock.method(catalogService, 'getMembers', async () => ({ members: directoryMembers, count: 2 }));
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${bucket}/${p}`]));
      }
    );

    // 1. Uji race condition: logout terjadi sebelum request selesai -> snapshot tidak boleh tersimpan
    const raceWarmup = startSessionMediaWarmup({
      userId: 'lib-1',
      role: 'librarian',
      avatarPath: 'lib-1/me.jpg',
      waitForPixels: true
    });
    clearSessionWarmup('lib-1');
    releaseBooks();
    await raceWarmup;
    assert.equal(getLibrarianBooksWarmupSnapshot('lib-1'), null);
    assert.equal(getLibrarianMembersWarmupSnapshot('lib-1'), null);

    // 2. Uji login librarian normal tanpa race -> snapshot buku & anggota terisi siap pakai
    await startSessionMediaWarmup({
      userId: 'lib-1',
      role: 'librarian',
      avatarPath: 'lib-1/me.jpg',
      waitForPixels: true
    });

    const booksSnap = getLibrarianBooksWarmupSnapshot('lib-1');
    const membersSnap = getLibrarianMembersWarmupSnapshot('lib-1');
    assert.ok(booksSnap);
    assert.ok(membersSnap);
    assert.equal(booksSnap.books[0].id, 'lb1');
    assert.equal(membersSnap.members.length, 2);
    assert.equal(getSyncCachedAvatarUrl('m1/photo.jpg'), 'https://signed.local/avatars/m1/photo.jpg');
    assert.equal(getSyncCachedAvatarUrl('m2/photo.png'), 'https://signed.local/avatars/m2/photo.png');

    invalidateMembersPrefetchCache();
    assert.equal(getLibrarianMembersWarmupSnapshot('lib-1'), null);
    assert.ok(getLibrarianBooksWarmupSnapshot('lib-1'));
  });

  it('never poisons member snapshot cache when getBooks returns an error or empty list', async () => {
    mock.method(catalogService, 'getBooks', async () => ({
      books: [],
      count: 0,
      error: 'Auth lock transient failure'
    }));
    mock.method(catalogService, 'getPublishedBookIds', async () => ({ ids: [] }));
    mock.method(catalogService, 'getCategoriesWithBookCounts', async () => ({ categories: [] }));
    mock.method(catalogService, 'getUserCollections', async () => ({
      libraryBookIds: [],
      favouriteBookIds: []
    }));
    mock.method(catalogService, 'getSavedLibraryBooks', async () => ({ books: [] }));
    mock.method(catalogService, 'getFavouriteBooks', async () => ({ books: [] }));

    await startSessionMediaWarmup({
      userId: 'user-err-1',
      role: 'member',
      avatarPath: null,
      waitForPixels: true
    });

    assert.equal(getMemberWarmupSnapshot('user-err-1'), null);
  });
});

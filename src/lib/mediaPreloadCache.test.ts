import { afterEach, beforeEach, describe, it, mock } from 'node:test';
import assert from 'node:assert/strict';
import {
  batchResolveAvatarUrls,
  batchResolveBookCoverUrls,
  clearAllMediaCaches,
  clearVolatileMediaCaches,
  ensurePreloadedAvatarUrl,
  ensurePreloadedCoverUrl,
  getPreferBlobUrl,
  getSyncCachedAvatarUrl,
  getSyncCachedCoverUrl,
  getSyncCachedMediaUrl,
  invalidateAvatarUrl,
  invalidateCoverUrl,
  invalidateMediaUrl,
  isImagePreloaded,
  normalizeMediaCachePath,
  preloadImageUrl,
  primeMediaUrlCache
} from './mediaPreloadCache';
import { catalogService } from '../services/catalogService';

describe('mediaPreloadCache', () => {
  beforeEach(() => {
    clearAllMediaCaches();
  });

  afterEach(() => {
    mock.restoreAll();
    clearAllMediaCaches();
  });

  it('normalizes storage paths by stripping leading slashes and bucket prefixes while preserving direct URLs', () => {
    assert.equal(normalizeMediaCachePath('book-covers', '/book-covers/book-1/cover.jpg'), 'book-1/cover.jpg');
    assert.equal(normalizeMediaCachePath('book-covers', 'book-covers/book-2/c.png'), 'book-2/c.png');
    assert.equal(normalizeMediaCachePath('avatars', '/avatars/user-1/avatar.webp'), 'user-1/avatar.webp');
    assert.equal(
      normalizeMediaCachePath('book-covers', 'https://cdn.example.com/img.png'),
      'https://cdn.example.com/img.png'
    );
    assert.equal(normalizeMediaCachePath('avatars', '   '), null);
    assert.equal(normalizeMediaCachePath('avatars', null), null);
  });

  it('primes, resolves synchronously, and invalidates cached URLs cleanly per bucket', () => {
    primeMediaUrlCache('book-covers', {
      '/book-covers/b1/front.jpg': 'https://signed.local/b1-front?token=abc'
    });
    primeMediaUrlCache('avatars', {
      'avatars/u1/me.png': 'https://signed.local/u1-me?token=xyz'
    });

    assert.equal(getSyncCachedCoverUrl('b1/front.jpg'), 'https://signed.local/b1-front?token=abc');
    assert.equal(getSyncCachedCoverUrl('/book-covers/b1/front.jpg'), 'https://signed.local/b1-front?token=abc');
    assert.equal(getSyncCachedAvatarUrl('u1/me.png'), 'https://signed.local/u1-me?token=xyz');
    assert.equal(getSyncCachedMediaUrl('book-covers', 'u1/me.png'), null);

    invalidateCoverUrl('b1/front.jpg');
    assert.equal(getSyncCachedCoverUrl('b1/front.jpg'), null);
    assert.equal(getSyncCachedAvatarUrl('u1/me.png'), 'https://signed.local/u1-me?token=xyz');

    invalidateAvatarUrl('/avatars/u1/me.png');
    assert.equal(getSyncCachedAvatarUrl('u1/me.png'), null);
  });

  it('invalidates preloaded image status when media entry is invalidated or cleared', async () => {
    const signedUrl = 'https://signed.local/cover-preloaded';
    primeMediaUrlCache('book-covers', { 'book-x/cover.jpg': signedUrl });
    await preloadImageUrl(signedUrl);
    assert.equal(isImagePreloaded(signedUrl), true);

    invalidateMediaUrl('book-covers', 'book-x/cover.jpg');
    assert.equal(isImagePreloaded(signedUrl), false);
    assert.equal(getSyncCachedCoverUrl('book-x/cover.jpg'), null);
  });

  it('batchResolveBookCoverUrls skips already-cached paths and batch-signs only missing paths', async () => {
    primeMediaUrlCache('book-covers', {
      'book-1/cover.jpg': 'https://signed.local/book-1'
    });

    const batchCalls: string[][] = [];
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (_bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        batchCalls.push(cleanPaths);
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${p}`]));
      }
    );

    const resolved = await batchResolveBookCoverUrls([
      'book-covers/book-1/cover.jpg',
      '/book-covers/book-2/cover.jpg',
      'book-2/cover.jpg',
      'book-3/cover.png',
      'https://external.example.com/static.jpg',
      null,
      undefined
    ]);

    assert.equal(batchCalls.length, 1);
    assert.deepEqual(batchCalls[0], ['book-2/cover.jpg', 'book-3/cover.png']);
    assert.equal(resolved['book-covers/book-1/cover.jpg'], 'https://signed.local/book-1');
    assert.equal(resolved['/book-covers/book-2/cover.jpg'], 'https://signed.local/book-2/cover.jpg');
    assert.equal(resolved['book-2/cover.jpg'], 'https://signed.local/book-2/cover.jpg');
    assert.equal(resolved['https://external.example.com/static.jpg'], 'https://external.example.com/static.jpg');

    // Memastikan cache RAM terisi untuk pemanggilan sinkron berikutnya
    assert.equal(getSyncCachedCoverUrl('book-3/cover.png'), 'https://signed.local/book-3/cover.png');

    // Pemanggilan ulang untuk path yang sama tidak memicu network request lagi
    await batchResolveBookCoverUrls(['book-2/cover.jpg', 'book-3/cover.png']);
    assert.equal(batchCalls.length, 1);
  });

  it('batchResolveAvatarUrls caches and clears completely via clearAllMediaCaches', async () => {
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (_bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${p}`]));
      }
    );

    const result = await batchResolveAvatarUrls(['user-1/a.png', '/avatars/user-2/b.webp']);
    assert.equal(result['user-1/a.png'], 'https://signed.local/user-1/a.png');
    assert.equal(result['/avatars/user-2/b.webp'], 'https://signed.local/user-2/b.webp');
    assert.equal(getSyncCachedAvatarUrl('user-2/b.webp'), 'https://signed.local/user-2/b.webp');

    clearAllMediaCaches();
    assert.equal(getSyncCachedAvatarUrl('user-1/a.png'), null);
    assert.equal(getSyncCachedAvatarUrl('user-2/b.webp'), null);
  });

  it('ensurePreloadedCoverUrl and ensurePreloadedAvatarUrl mark media preloaded and pass through blob/data URLs safely', async () => {
    assert.equal(getPreferBlobUrl('blob:https://maktabah.local/123'), 'blob:https://maktabah.local/123');
    assert.equal(isImagePreloaded('blob:https://maktabah.local/123'), true);
    assert.equal(getPreferBlobUrl(null), null);

    mock.method(catalogService, 'getSignedMediaUrl', async (bucket: string, path: string) => {
      return `https://signed.local/${bucket}/${path}`;
    });

    const cover = await ensurePreloadedCoverUrl('book-99/cover.jpg');
    const avatar = await ensurePreloadedAvatarUrl('user-99/avatar.jpg');
    assert.equal(cover, 'https://signed.local/book-covers/book-99/cover.jpg');
    assert.equal(avatar, 'https://signed.local/avatars/user-99/avatar.jpg');
    assert.equal(isImagePreloaded(cover), true);
    assert.equal(isImagePreloaded(avatar), true);
  });

  it('batchResolveBookCoverUrls with waitForPixels: false signs without preloading pixels and clearVolatileMediaCaches clears RAM', async () => {
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (_bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${p}`]));
      }
    );

    const resolved = await batchResolveBookCoverUrls(['book-lazy/cover.webp'], { waitForPixels: false });
    assert.equal(resolved['book-lazy/cover.webp'], 'https://signed.local/book-lazy/cover.webp');
    assert.equal(getSyncCachedCoverUrl('book-lazy/cover.webp'), 'https://signed.local/book-lazy/cover.webp');
    assert.equal(isImagePreloaded(resolved['book-lazy/cover.webp']), false);

    clearVolatileMediaCaches();
    assert.equal(getSyncCachedCoverUrl('book-lazy/cover.webp'), null);
  });

  it('batchResolveBookCoverUrls defaults to signing URLs only without background pixel preloads when options are omitted', async () => {
    mock.method(
      catalogService,
      'getBatchSignedMediaUrls',
      async (_bucket: 'book-covers' | 'avatars' | 'ebooks-private', paths: (string | null | undefined)[]) => {
        const cleanPaths = paths.filter((p): p is string => Boolean(p));
        return Object.fromEntries(cleanPaths.map((p) => [p, `https://signed.local/${p}`]));
      }
    );

    const resolved = await batchResolveBookCoverUrls(['book-default-lazy/cover.webp']);
    assert.equal(resolved['book-default-lazy/cover.webp'], 'https://signed.local/book-default-lazy/cover.webp');
    assert.equal(
      isImagePreloaded(resolved['book-default-lazy/cover.webp']),
      false,
      'batchResolveBookCoverUrls tidak boleh mengunduh piksel di latar belakang secara diam-diam'
    );
  });
});


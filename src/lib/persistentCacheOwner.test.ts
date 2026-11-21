import { beforeEach, describe, it } from 'node:test';
import assert from 'node:assert/strict';
import {
  clearAllPersistentPrivateCaches,
  readPersistentCacheOwner,
  reconcilePersistentCacheOwner,
  writePersistentCacheOwner
} from './persistentCacheOwner';

describe('persistentCacheOwner', () => {
  beforeEach(() => {
    writePersistentCacheOwner(null);
  });

  it('preserves persistent caches when the same account resumes after auto-lock or browser reopen', async () => {
    let purgeCalls = 0;
    const hooks = {
      clearVolatileCaches: () => {
        purgeCalls += 1;
      },
      clearFlipbookCache: async () => {
        purgeCalls += 1;
      },
      clearMediaBlobCache: async () => {
        purgeCalls += 1;
      },
      clearDdcTextCache: async () => {
        purgeCalls += 1;
      }
    };

    const first = await reconcilePersistentCacheOwner('member-uuid-1', hooks);
    assert.equal(first.switchedAccount, false);
    assert.equal(first.ownerId, 'member-uuid-1');
    assert.equal(readPersistentCacheOwner(), 'member-uuid-1');
    assert.equal(purgeCalls, 0);

    const resumed = await reconcilePersistentCacheOwner('member-uuid-1', hooks);
    assert.equal(resumed.switchedAccount, false);
    assert.equal(resumed.ownerId, 'member-uuid-1');
    assert.equal(purgeCalls, 0, 'Cache persisten akun yang sama tidak boleh dihapus saat resume');
  });

  it('purges all persistent private caches when a different account logs in on the same browser', async () => {
    const called: string[] = [];
    const hooks = {
      clearVolatileCaches: () => {
        called.push('volatile');
      },
      clearFlipbookCache: async () => {
        called.push('flipbook');
      },
      clearMediaBlobCache: async () => {
        called.push('media');
      },
      clearDdcTextCache: async () => {
        called.push('ddc');
      },
      clearRecentSearches: () => {
        called.push('recentSearches');
      }
    };

    await reconcilePersistentCacheOwner('member-uuid-1', hooks);
    const switched = await reconcilePersistentCacheOwner('librarian-uuid-2', hooks);

    assert.equal(switched.switchedAccount, true);
    assert.equal(switched.ownerId, 'librarian-uuid-2');
    assert.equal(readPersistentCacheOwner(), 'librarian-uuid-2');
    assert.deepEqual(called, ['volatile', 'recentSearches', 'flipbook', 'media', 'ddc']);
  });

  it('clearAllPersistentPrivateCaches resets owner and continues even if a hook rejects', async () => {
    writePersistentCacheOwner('member-uuid-1');
    let ddcCleared = false;
    let recentCleared = false;

    await clearAllPersistentPrivateCaches({
      clearVolatileCaches: () => {
        throw new Error('volatile failed');
      },
      clearRecentSearches: () => {
        recentCleared = true;
      },
      clearFlipbookCache: async () => {
        throw new Error('idb locked');
      },
      clearDdcTextCache: async () => {
        ddcCleared = true;
      }
    });

    assert.equal(readPersistentCacheOwner(), null);
    assert.equal(recentCleared, true);
    assert.equal(ddcCleared, true);
  });
});

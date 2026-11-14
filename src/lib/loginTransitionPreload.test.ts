import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import {
  selectPreferredVideoFormat,
  getCachedLoginVideo,
  LOGIN_ANIMATION_WEBM_NOBG_URL,
  LOGIN_ANIMATION_MP4_CLEAN_URL,
} from './loginTransitionPreload';

describe('loginTransitionPreload', () => {
  it('selects webm for desktop Chrome/Edge/Firefox when VP9 is supported', () => {
    const chromeUa =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36';
    assert.equal(selectPreferredVideoFormat(chromeUa, 'probably'), 'webm');
    assert.equal(selectPreferredVideoFormat(chromeUa, 'maybe'), 'webm');
  });

  it('selects mp4 fallback for desktop/iOS Safari', () => {
    const safariUa =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 14_5) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Safari/605.1.15';
    assert.equal(selectPreferredVideoFormat(safariUa, 'probably'), 'mp4');
  });

  it('selects mp4 fallback when browser reports no VP9 support', () => {
    const firefoxUa =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:131.0) Gecko/20100101 Firefox/131.0';
    assert.equal(selectPreferredVideoFormat(firefoxUa, ''), 'mp4');
  });

  it('exports valid static asset URLs and returns null cache safely in Node', () => {
    assert.ok(LOGIN_ANIMATION_WEBM_NOBG_URL.endsWith('.webm'));
    assert.ok(LOGIN_ANIMATION_MP4_CLEAN_URL.endsWith('.mp4'));
    assert.equal(getCachedLoginVideo(), null);
  });
});

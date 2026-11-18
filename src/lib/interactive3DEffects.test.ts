import test from 'node:test';
import assert from 'node:assert/strict';
import {
  computePointerPercent,
  isCardElement,
  isExcludedInteractiveElement,
  isInteractiveCardElement,
  resolveInteractiveTargets,
} from './interactive3DEffects.js';

function createMockElement(opts: {
  tagName?: string;
  className?: string;
  attributes?: Record<string, string>;
  parent?: Element | null;
}): Element {
  const attrs = new Map<string, string>(Object.entries(opts.attributes || {}));
  const tagName = (opts.tagName || 'DIV').toUpperCase();
  const className = opts.className || '';

  const el = {
    tagName,
    className,
    parentElement: opts.parent ?? null,
    style: {
      transform: '',
      setProperty: () => {},
      removeProperty: () => {},
    },
    hasAttribute: (k: string) => attrs.has(k),
    getAttribute: (k: string) => (attrs.has(k) ? attrs.get(k)! : null),
    setAttribute: (k: string, v: string) => {
      attrs.set(k, v);
    },
    removeAttribute: (k: string) => {
      attrs.delete(k);
    },
    matches: (sel: string) => {
      if (sel.includes('#digital-member-card') && attrs.get('id') === 'digital-member-card') return true;
      if (sel.includes('[data-no-3d="true"]') && attrs.get('data-no-3d') === 'true') return true;
      return false;
    },
    closest: (sel: string): Element | null => {
      let cur: any = el;
      while (cur) {
        if (sel === 'button' && cur.tagName === 'BUTTON') return cur;
        if (sel.includes('[data-no-3d="true"]') && cur.getAttribute?.('data-no-3d') === 'true') return cur;
        if (sel.includes('#digital-member-card') && cur.getAttribute?.('id') === 'digital-member-card') return cur;
        cur = cur.parentElement;
      }
      return null;
    },
  } as unknown as Element;

  return el;
}

test('interactive3DEffects: computes clamped pointer percentage cleanly', () => {
  assert.deepEqual(computePointerPercent({ left: 100, top: 200, width: 200, height: 100 }, 200, 250), {
    x: 50,
    y: 50,
  });
  assert.deepEqual(computePointerPercent({ left: 100, top: 200, width: 200, height: 100 }, 50, 500), {
    x: 0,
    y: 100,
  });
  assert.deepEqual(computePointerPercent({ left: 0, top: 0, width: 0, height: 0 }, 10, 10), {
    x: 50,
    y: 50,
  });
});

test('interactive3DEffects: excludes disabled buttons and data-no-3d elements', () => {
  const disabledBtn = createMockElement({
    tagName: 'BUTTON',
    attributes: { disabled: '' },
  });
  const optedOut = createMockElement({
    tagName: 'DIV',
    attributes: { 'data-no-3d': 'true' },
  });
  const enabledBtn = createMockElement({
    tagName: 'BUTTON',
    className: 'rounded-xl bg-[#166554] text-white',
  });

  assert.equal(isExcludedInteractiveElement(disabledBtn), true);
  assert.equal(isExcludedInteractiveElement(optedOut), true);
  assert.equal(isExcludedInteractiveElement(enabledBtn), false);
});

test('interactive3DEffects: identifies cards and distinguishes interactive cards from static panels', () => {
  const bookCard = createMockElement({
    tagName: 'ARTICLE',
    className: 'h-full rounded-2xl bg-white border border-[#2EAF90]/20 p-3 cursor-pointer',
    attributes: { role: 'button' },
  });
  const panelCard = createMockElement({
    tagName: 'DIV',
    className: 'p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-3',
  });
  const tinyIconBox = createMockElement({
    tagName: 'DIV',
    className: 'w-7 h-7 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25',
  });
  const modalBackdrop = createMockElement({
    tagName: 'DIV',
    className: 'fixed inset-0 bg-black/60 rounded-2xl',
  });

  assert.equal(isCardElement(bookCard), true);
  assert.equal(isInteractiveCardElement(bookCard), true);

  assert.equal(isCardElement(panelCard), true);
  assert.equal(isInteractiveCardElement(panelCard), false);

  assert.equal(isCardElement(tinyIconBox), false);
  assert.equal(isCardElement(modalBackdrop), false);
});

test('interactive3DEffects: isolates button press inside an interactive card cleanly', () => {
  const prevDoc = (globalThis as any).document;
  const mockBody = createMockElement({ tagName: 'BODY' });
  const card = createMockElement({
    tagName: 'ARTICLE',
    className: 'rounded-2xl bg-white border cursor-pointer p-3',
    attributes: { role: 'button' },
    parent: mockBody,
  });
  const actionBtn = createMockElement({
    tagName: 'BUTTON',
    className: 'w-7 h-7 rounded-lg bg-white border',
    parent: card,
  });
  const innerSvg = createMockElement({
    tagName: 'SVG',
    parent: actionBtn,
  });

  (globalThis as any).document = { body: mockBody, documentElement: mockBody };

  try {
    const fromInnerBtn = resolveInteractiveTargets(innerSvg as unknown as EventTarget);
    assert.equal(fromInnerBtn.button, actionBtn);
    assert.equal(fromInnerBtn.card, card);
    assert.equal(fromInnerBtn.isButtonInsideCard, true);

    const fromCardSurface = resolveInteractiveTargets(card as unknown as EventTarget);
    assert.equal(fromCardSurface.button, null);
    assert.equal(fromCardSurface.card, card);
    assert.equal(fromCardSurface.isButtonInsideCard, false);

    const cardTitle = createMockElement({ tagName: 'H4', parent: card });
    const fromCardChild = resolveInteractiveTargets(cardTitle as unknown as EventTarget);
    assert.equal(fromCardChild.button, null);
    assert.equal(fromCardChild.card, card);
    assert.equal(fromCardChild.isButtonInsideCard, false);
  } finally {
    if (prevDoc === undefined) {
      delete (globalThis as any).document;
    } else {
      (globalThis as any).document = prevDoc;
    }
  }
});

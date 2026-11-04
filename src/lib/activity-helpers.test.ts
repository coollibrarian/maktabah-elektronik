import test from 'node:test';
import assert from 'node:assert/strict';

export function getActionCategory(action: string): 'created' | 'updated' | 'archived' | 'restored' | 'deleted' | 'ddc' | 'other' {
  const act = action.toLowerCase();
  if (act.includes('create') || act === 'created' || act === 'book_created') {
    return 'created';
  }
  if (act.includes('delete') || act === 'deleted' || act === 'book_deleted') {
    return 'deleted';
  }
  if (act.includes('update') || act === 'metadata_updated' || act === 'book_updated') {
    return 'updated';
  }
  if (act.includes('archive') || act === 'archived' || act === 'book_archived') {
    return 'archived';
  }
  if (act.includes('restore') || act === 'restored' || act === 'book_restored') {
    return 'restored';
  }
  if (act.includes('ddc')) {
    return 'ddc';
  }
  return 'other';
}

export function formatActivitySummary(action: string, title?: string): string {
  const t = title ? `"${title}"` : 'buku';
  switch (getActionCategory(action)) {
    case 'created':
      return `Buku baru ${t} ditambahkan ke katalog`;
    case 'deleted':
      return `Buku ${t} dihapus permanen dari basis data`;
    case 'updated':
      return `Metadata ${t} diperbarui`;
    case 'archived':
      return `Buku ${t} diarsipkan dari katalog`;
    case 'restored':
      return `Buku ${t} dipulihkan kembali ke katalog aktif`;
    case 'ddc':
      return `Klasifikasi DDC pada ${t} diverifikasi`;
    default:
      return `Aktivitas tercatat pada ${t}`;
  }
}

test('getActionCategory: maps both DB trigger and client action names correctly', () => {
  assert.equal(getActionCategory('book_created'), 'created');
  assert.equal(getActionCategory('created'), 'created');
  assert.equal(getActionCategory('book_deleted'), 'deleted');
  assert.equal(getActionCategory('deleted'), 'deleted');
  assert.equal(getActionCategory('book_updated'), 'updated');
  assert.equal(getActionCategory('metadata_updated'), 'updated');
  assert.equal(getActionCategory('book_archived'), 'archived');
  assert.equal(getActionCategory('archived'), 'archived');
  assert.equal(getActionCategory('book_restored'), 'restored');
  assert.equal(getActionCategory('restored'), 'restored');
  assert.equal(getActionCategory('ddc_verified'), 'ddc');
  assert.equal(getActionCategory('DDC verified'), 'ddc');
  assert.equal(getActionCategory('custom_action'), 'other');
});

test('formatActivitySummary: formats informative Indonesian summaries', () => {
  assert.equal(
    formatActivitySummary('book_created', 'Fire & Blood'),
    'Buku baru "Fire & Blood" ditambahkan ke katalog'
  );
  assert.equal(
    formatActivitySummary('book_deleted', 'A Storm of Swords'),
    'Buku "A Storm of Swords" dihapus permanen dari basis data'
  );
  assert.equal(
    formatActivitySummary('archived', 'Fire & Blood'),
    'Buku "Fire & Blood" diarsipkan dari katalog'
  );
});

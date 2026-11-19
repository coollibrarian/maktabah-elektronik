/**
 * Maktabah Elektronik — Priority LIFO Back Layer Stack
 * Menangani tombol Back Android (hardware / gestur tepi) agar menutup lapisan aktif
 * paling atas terlebih dahulu (Drawer Navigasi -> Modal Sitasi -> PDF Reader -> Detail Buku -> Drawer Menu)
 * dan tidak langsung mengeluarkan pengguna dari aplikasi secara mendadak.
 */

export interface BackLayerEntry {
  id: string;
  priority: number;
  order: number;
  onClose: () => void;
}

export class MobileBackStack {
  private layers: BackLayerEntry[] = [];
  private seq = 0;

  register(id: string, priority: number, onClose: () => void): void {
    this.unregister(id);
    this.layers.push({
      id,
      priority,
      order: ++this.seq,
      onClose
    });
  }

  unregister(id: string): void {
    this.layers = this.layers.filter((entry) => entry.id !== id);
  }

  size(): number {
    return this.layers.length;
  }

  peekTop(): BackLayerEntry | null {
    if (this.layers.length === 0) return null;
    let top = this.layers[0];
    for (let i = 1; i < this.layers.length; i++) {
      const candidate = this.layers[i];
      if (
        candidate.priority > top.priority ||
        (candidate.priority === top.priority && candidate.order > top.order)
      ) {
        top = candidate;
      }
    }
    return top;
  }

  /**
   * Menutup lapisan dengan prioritas tertinggi (atau terbaru jika prioritas sama).
   * Mengembalikan true jika ada lapisan yang ditutup.
   */
  handleBack(): boolean {
    const top = this.peekTop();
    if (!top) return false;
    this.unregister(top.id);
    top.onClose();
    return true;
  }

  clear(): void {
    this.layers = [];
  }
}

export const sharedMobileBackStack = new MobileBackStack();

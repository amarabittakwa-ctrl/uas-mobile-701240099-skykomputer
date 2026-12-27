#!/usr/bin/env python3
"""Ambil screenshot final Skykomputer pada viewport HP (390x844).

Dijalankan workflow GitHub Actions terhadap build web lokal.
Interaksi memakai pohon semantics Flutter web (teks/aria-label),
bukan koordinat buta. Hasil: docs/screenshots/01..05-*.png
"""
import sys
import time
from pathlib import Path

from playwright.sync_api import sync_playwright

URL = "http://127.0.0.1:8000/"
OUT = Path("docs/screenshots")
OUT.mkdir(parents=True, exist_ok=True)


def shot(page, name):
    page.wait_for_timeout(900)
    page.screenshot(path=str(OUT / name))
    print(f"screenshot {name}", flush=True)


def semantics_texts(page):
    return page.evaluate(
        """() => Array.from(document.querySelectorAll('flt-semantics'))
            .map(e => (e.getAttribute('aria-label') || e.textContent || '').trim())
            .filter(t => t.length > 0)"""
    )


def click_text(page, text, exact=False, timeout=15000, index=0):
    """Klik elemen semantics yang teks/aria-label-nya mengandung `text`."""
    deadline = time.time() + timeout / 1000
    while time.time() < deadline:
        clicked = page.evaluate(
            """([text, exact, index]) => {
                const els = Array.from(document.querySelectorAll('flt-semantics'));
                const match = els.filter(e => {
                    const t = (e.getAttribute('aria-label') || e.textContent || '').trim();
                    return exact ? t === text : t.includes(text);
                });
                // Elemen paling spesifik = teks terpendek.
                match.sort((a, b) =>
                    (a.textContent || '').length - (b.textContent || '').length);
                const el = match[index] || match[0];
                if (!el) return false;
                el.click();
                return true;
            }""",
            [text, exact, index],
        )
        if clicked:
            page.wait_for_timeout(700)
            return True
        page.wait_for_timeout(500)
    raise RuntimeError(f"elemen semantics tidak ditemukan: {text!r}; "
                       f"yang ada: {semantics_texts(page)[:40]}")


def wait_snackbar_gone(page, timeout=20000):
    deadline = time.time() + timeout / 1000
    while time.time() < deadline:
        if not any("masuk ke keranjang" in t for t in semantics_texts(page)):
            return
        page.wait_for_timeout(600)
    print("peringatan: SnackBar masih tampil", flush=True)


def scroll_down(page, pixels):
    page.mouse.move(195, 420)
    page.mouse.wheel(0, pixels)
    page.wait_for_timeout(900)


def fill_field(page, label, value):
    """Isi TextField Flutter web lewat elemen input semantics-nya."""
    field = page.get_by_label(label)
    field.first.click(force=True)
    page.wait_for_timeout(400)
    page.keyboard.type(value, delay=25)
    page.wait_for_timeout(400)


def main():
    with sync_playwright() as p:
        browser = p.chromium.launch()
        page = browser.new_page(
            viewport={"width": 390, "height": 844},
            device_scale_factor=2,
            is_mobile=True,
            has_touch=True,
        )
        page.goto(URL, wait_until="load", timeout=60000)
        page.wait_for_timeout(9000)

        # 1. Beranda (hero + pencarian).
        shot(page, "01-beranda.png")

        # Aktifkan semantics supaya elemen bisa diklik berdasarkan teks.
        # Placeholder berada di luar viewport, jadi klik lewat JavaScript.
        page.evaluate(
            "() => { const el = document.querySelector("
            "'flt-semantics-placeholder'); if (el) el.click(); }"
        )
        page.wait_for_timeout(1500)
        print("semantics:", semantics_texts(page)[:30], flush=True)

        # 2. Katalog terfilter kategori Laptop.
        click_text(page, "Laptop", exact=True)
        scroll_down(page, 980)
        shot(page, "02-katalog-kategori.png")

        # Tambah dua produk laptop ke keranjang.
        click_text(page, "+ Keranjang", index=0)
        wait_snackbar_gone(page)
        scroll_down(page, 350)
        click_text(page, "+ Keranjang", index=1)
        wait_snackbar_gone(page)

        # 3. Keranjang belanja.
        scroll_down(page, -3000)
        click_text(page, "Keranjang belanja")
        page.wait_for_timeout(1200)
        shot(page, "03-keranjang.png")

        # 4. Checkout: formulir pemesan terisi data contoh.
        scroll_down(page, 900)
        fill_field(page, "Nama lengkap", "Amara Bittakwa")
        fill_field(page, "Nomor WhatsApp", "081234567890")
        fill_field(page, "Alamat pengiriman", "Jl. Contoh No. 1, Jambi")
        scroll_down(page, 500)
        shot(page, "04-checkout.png")

        # 5. Pesanan berhasil. Gulir sampai paling bawah lalu klik tombol
        # pada koordinatnya (tombol berada di bawah panel total).
        scroll_down(page, 2000)
        page.wait_for_timeout(800)
        for attempt in range(3):
            page.mouse.click(195, 789)
            page.wait_for_timeout(1500)
            if any("Pesanan Berhasil" in t for t in semantics_texts(page)):
                break
            print(f"dialog belum muncul, percobaan {attempt + 1}", flush=True)
            click_text(page, "Pesan Sekarang")
            page.wait_for_timeout(1500)
            if any("Pesanan Berhasil" in t for t in semantics_texts(page)):
                break
        shot(page, "05-pesanan-berhasil.png")

        browser.close()
    print("selesai: 5 screenshot di docs/screenshots/")


if __name__ == "__main__":
    try:
        main()
    except Exception as exc:  # tetap commit screenshot yang sudah jadi
        print(f"GAGAL: {exc}", file=sys.stderr)
        sys.exit(1)

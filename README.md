# Skykomputer

Aplikasi pemesanan laptop, komputer, aksesoris, dan alat elektronik untuk toko Skykomputer. Proyek ini dibuat untuk UAS Pemrograman Mobile (SIF65005), Semester V, Program Studi Sistem Informasi, Universitas Islam Negeri Sulthan Thaha Saifuddin Jambi.

Preview web: https://skykomputer.amarabittakwa.web.id/
Preview GitHub Pages: https://amarabittakwa-ctrl.github.io/uas-mobile-701240099-skykomputer/

## Identitas

- Nama: Amara Bittakwa
- NIM: 701240099
- Kelas: SI 5D
- Mata kuliah: Pemrograman Mobile (SIF65005)
- Dosen pengampu: Ahmad Nasukha, S.Hum., M.S.I.

## Masalah yang diselesaikan

Pelanggan toko komputer sering harus datang atau bertanya satu per satu untuk mengetahui produk dan harga. Skykomputer menyediakan katalog yang dapat dicari dan difilter, keranjang belanja dengan total harga otomatis, serta formulir pemesanan dalam satu aplikasi.

## Fitur

- Katalog produk laptop, komputer, aksesoris, dan elektronik (9 produk contoh)
- Pencarian produk berdasarkan nama, kategori, dan deskripsi
- Filter berdasarkan kategori: Semua, Laptop, Komputer, Aksesoris, Elektronik
- Keranjang belanja dengan tambah/kurang jumlah produk (tidak melebihi stok)
- Total pembayaran otomatis dalam Rupiah
- Formulir pemesan: nama, nomor WhatsApp (tervalidasi 9–15 digit), dan alamat
- Pilihan metode pembayaran: Transfer Bank, E-Wallet, atau Bayar di Toko
- Dialog notifikasi pesanan berhasil berisi nama, metode pembayaran, dan total
- Tampilan responsif untuk HP, tablet, dan web
- **Aplikasi tanpa login** — tidak ada akun uji karena aplikasi langsung bisa dipakai

## Screenshot

Tampilan pada viewport HP (390×844):

| Beranda | Katalog kategori Laptop | Keranjang |
| --- | --- | --- |
| ![Beranda](docs/screenshots/01-beranda.png) | ![Katalog kategori](docs/screenshots/02-katalog-kategori.png) | ![Keranjang](docs/screenshots/03-keranjang.png) |

| Checkout | Pesanan berhasil |
| --- | --- |
| ![Checkout](docs/screenshots/04-checkout.png) | ![Pesanan berhasil](docs/screenshots/05-pesanan-berhasil.png) |

## Cara menjalankan

Pastikan Flutter sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
```

Untuk menjalankan sebagai website di Chrome:

```bash
flutter run -d chrome
```

Untuk membuat versi web:

```bash
flutter build web
```

Memeriksa kode dengan analyzer:

```bash
flutter analyze
```

## Struktur proyek

- `lib/main.dart` — seluruh kode aplikasi (model produk, halaman beranda, kartu produk, halaman keranjang & checkout) dalam satu file agar mudah dipelajari
- `web/` — berkas platform web (judul, favicon, manifest)
- `tool/generate_android_icon.py` — membuat ikon launcher Android Skykomputer saat build APK
- `tool/capture_screenshots.py` — mengambil screenshot aplikasi pada viewport HP
- `.github/workflows/` — workflow build APK release, deploy GitHub Pages, dan screenshot

## Cara install APK di HP Android

1. Buka tautan APK release v1.0.0 pada bagian Tautan di bawah.
2. Unduh berkas `Skykomputer_701240099_v1.0.0.apk` (APK release, bukan debug).
3. Buka berkas yang sudah diunduh, lalu izinkan install dari sumber ini bila Android memintanya.
4. Setelah terinstall, buka aplikasi **Skykomputer** dari daftar aplikasi. Aplikasi langsung bisa dipakai tanpa login.

## Pengujian singkat

Pengujian tampilan dan alur dilakukan pada viewport HP 390x844: filter kategori Laptop menampilkan 2 produk, keranjang ASUS + Lenovo menghasilkan total Rp 15.498.000, dan checkout dengan data valid sampai ke dialog pesanan berhasil. Pemeriksaan kode (`flutter analyze`) dan build web berjalan hijau pada workflow GitHub Actions untuk commit final aplikasi. Tabel pengujian lengkap ada di laporan PDF.

## Tautan

- APK release v1.0.0: https://github.com/amarabittakwa-ctrl/uas-mobile-701240099-skykomputer/releases/tag/v1.0.0
- Video penjelasan: _ditambahkan setelah video diunggah_

## Catatan data contoh / simulasi

Data produk pada versi ini masih berupa **data contoh** di dalam kode (`lib/main.dart`) dan proses pemesanan masih **simulasi**: pesanan tidak disimpan ke database dan tidak ada pembayaran asli. Nama dan nomor pada screenshot checkout adalah data contoh. Pengembangan berikutnya adalah menghubungkan aplikasi ke database dan pembayaran asli.

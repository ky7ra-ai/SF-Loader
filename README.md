# SF Loader – tema "Crimson Dojo" untuk SF2 Bundle Workshop

Patch **tampilan saja** untuk *SF2 Bundle Workshop* v0.16.13-rc (`com.skyport.bundleworkshop`),
alat offline untuk membuka dan membangun bundle UnityFS Shadow Fight 2.
Aplikasi aslinya karya **Team Skyport** (Oustak SF2, Raider Low Sprite, dkk). Repo ini **tidak**
berisi APK asli maupun kode hasil dekompilasi; skrip hanya menerapkan perubahan tema ke salinan APK milikmu sendiri.
Layar Credits, tautan, dan atribusi pembuat tidak diubah.

*English: a visual-only reskin patch for SF2 Bundle Workshop. Bring your own copy of the APK; no original code is redistributed.*

## Hasil analisis singkat APK
| Hal | Isi |
|---|---|
| Paket / versi | `com.skyport.bundleworkshop`, 0.16.13-rc (code 42), min SDK 26, target 34 |
| Izin | `FOREGROUND_SERVICE(_DATA_SYNC)`, `POST_NOTIFICATIONS`, `WAKE_LOCK`. Tidak ada izin INTERNET: semua proses lokal |
| Komponen | `MainActivity` (seluruh UI, ±5.6 rb baris, dibangun lewat kode, tanpa layout XML) dan `BundleJobService` (foreground service untuk build/ekspor) |
| Fungsi | Buka UnityFS / ZIP, ekspor gambar PNG, XML, model, audio OGG/WAV, ganti atau tambah resource, TPSheet/atlas, bangun bundle (Raw/LZ4/HC), dekripsi XML SF2, preview model 3D dan audio, bahasa EN/RU/KZ |
| Tema | 8 field warna terpusat (`u0..B0`) + helper `p0` (bentuk), `t0` (tombol); hampir tidak ada warna yang di-hardcode |
| Tanda tangan | Hanya ditampilkan di layar Credits (SHA-256), tidak dipakai sebagai pemeriksaan integritas |

## Yang diubah
**Tampilan**
* Palet baru dari referensi: panel gelap arang / panel terang biru-abu, aksen **coral**
* Kartu dan kolom input lebih membulat (radius ×2), tombol berbentuk pil, tab aktif berwarna coral
* Elemen SF2: emblem perisai dengan dua katana bersilang (judul, splash, ikon launcher), garis tipis bergaris diagonal seperti slider referensi
* Progress bar, seek bar audio, dan checkbox berwarna coral

**Tata letak (minimalis)**
* Header ringkas: emblem, judul (ketuk = Credits), pilihan bahasa
* **Navbar bawah** berbentuk pil: *Open · Create · Help*. Tombol-tombolnya memakai handler yang sama dengan sebelumnya
* Tombol "?" pindah dari header ke navbar; baris mode Open/Create pindah dari atas ke navbar
* Padding halaman dan jarak antar baris dilonggarkan
* Baris aksi bawah (⋯, ekspor ZIP, Build), pencarian, filter, kategori, daftar, dan dialog tidak dihapus

Tidak ada logika parsing, build, impor/ekspor, audio, XML, maupun handler klik yang disentuh.

## Cara pakai
```bash
./build.sh /path/ke/SF2-Bundle-Workshop.apk
```
Hasilnya APK **tanpa tanda tangan**; tanda tangani dengan keystore milikmu (lihat komentar di `build.sh`).
APK hasil patch tidak bisa menimpa instalasi asli karena tanda tangannya berbeda; copot dulu atau pakai perangkat lain.

## Struktur
```
patch/apply_theme.py   skrip patch (setiap penggantian harus cocok tepat 1 kali, jika tidak berhenti)
patch/helpers.smali    metode tampilan baru (emblem, navbar, bar, tint)
patch/res/             vector emblem, bar energi, pola garis, ikon launcher
design/icon_preview.png
```

## Status pengujian
Smali berhasil dirakit, APK ditandatangani dan diverifikasi (v2/v3), ID resource cocok setelah build. **Belum diuji di perangkat/emulator**; periksa tampilan setelah dipasang.

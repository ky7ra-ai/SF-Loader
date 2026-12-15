# SF Loader – SF2 TOOLS (tema "Lime Glass")

Patch **tampilan** untuk *SF2 Bundle Workshop* v0.16.13-rc (kini bernama **SF2 TOOLS**) (`com.skyport.bundleworkshop`), editor offline bundle UnityFS Shadow Fight 2.
Repo ini tidak menyimpan APK asli maupun kode hasil dekompilasi; skrip menerapkan perubahan ke salinan APK milikmu.

## Hasil analisis singkat APK
| Hal | Isi |
|---|---|
| Paket / versi | `com.skyport.bundleworkshop`, 0.16.13-rc (code 42), min SDK 26, target 34 |
| Izin | `FOREGROUND_SERVICE(_DATA_SYNC)`, `POST_NOTIFICATIONS`, `WAKE_LOCK`. Tidak ada INTERNET: semua proses lokal |
| Komponen | `MainActivity` (seluruh UI, dibangun lewat kode, tanpa layout XML) dan `BundleJobService` (foreground service build/ekspor) |
| Fungsi | Buka UnityFS / ZIP, ekspor PNG/XML/model/audio, ganti atau tambah resource, TPSheet/atlas, bangun bundle (Raw/LZ4/HC), dekripsi XML SF2, preview model dan audio, bahasa EN/RU (+ Indonesia setelah patch; slot Kazakh diganti) |
| Tema | 8 field warna terpusat (`u0..B0`) + helper `p0` (bentuk), `t0` (tombol) |

## Struktur aplikasi setelah patch
```
Home (menu awal)  ── Open  ──► layar kerja Open (lama, hanya ganti warna + tombol Back)
                  └─ Create ─► layar kerja Create (lama)
Settings          ── Tema: System / Light / Dark   ── Bahasa: English / Indonesia / Русский
About             ── Tentang aplikasi · Workshop Guide · Cek update · versi aplikasi (tanpa baris Pengembang)
Navbar bawah (glass): Home · Settings · About
```
* Tombol Back / tombol sistem dari layar kerja kembali ke Home. Selama ada proses berjalan, kembali ke Home ditahan.
* **Workshop Guide** memanggil dialog panduan yang sama dengan tombol "?" lama; baris Pengembang dihapus dari About (privasi).
* **Cek update** membuka halaman rilis di browser (`UPDATE_URL` di `SfUi.java`, default `https://github.com/ky7ra-ai/SF-Loader/releases`). App ini tidak punya izin INTERNET, jadi pengecekan tidak dilakukan di dalam aplikasi.
* Pilihan tema disimpan di preferensi `sf_theme` (0 sistem, 1 terang, 2 gelap); bahasa memakai preferensi `lang` yang sama dengan sebelumnya (0 English, 1 Rusia, 2 Indonesia; yang tadinya Kazakh kini Indonesia).

## Nama, ikon, splash, bahasa
* **Nama**: label launcher, notifikasi, dialog dan header laporan memakai `SF2 TOOLS` (paket `com.skyport.bundleworkshop` tidak diubah).
* **Logo** (orisinal, dibuat oleh `patch/tools/make_logo.py`): cincin "O" dari TOOLS yang terbelah satu tebasan diagonal sehingga membentuk huruf S, hitam `#0A0A0A` di atas lime `#DFFD3B` (warna UI). Dipakai sebagai ikon launcher (adaptive + PNG semua densitas) dan ikon di dalam aplikasi (`sf_emblem`, vektor). Pratinjau: `design/icon_preview.png`.
* **Splash** (`SfSplash.java`, 2,4 detik, full screen), mengikuti video referensi "Bolt": logo kecil berdenyut di latar aplikasi → berubah jadi bidang lime miring yang membesar menyapu layar → logo + tulisan SF2 TOOLS muncul di atas lime (satu kilatan putih, lalu hitam) → sapuan miring berwarna latar Beranda menghapus lime. Warna mengikuti UI: latar = latar Beranda (gelap/terang), logo lime di tema gelap dan hitam di tema terang. Status bar + navigasi disembunyikan selama splash (juga di bawah notch) dan muncul lagi saat Beranda dibuat. Tombol Back diabaikan selama splash. Audio dari video tidak dipakai.
* **Konfirmasi keluar**: menekan Back di Beranda memunculkan dialog "Keluar dari aplikasi?" (Batal / Keluar; EN/ID/RU, gaya sesuai tema). Saat ada proses berjalan, perilaku asli dipertahankan (aplikasi dikirim ke latar, bukan ditutup).
* **Dialog modern**: semua AlertDialog (Open bundle / ZIP, Export, Build, Reset, dll.) memakai tema dialog sendiri (`patch/res/values/sf_dialog.xml`, di-overlay lewat `alertDialogTheme` di `SfUi.palette`): sudut 28dp, warna kartu/teks/garis mengikuti tema gelap atau terang, judul tebal, tombol berbentuk pill (aksi utama lime + teks hitam, Batal abu), tanpa huruf kapital semua.
* **Dialog kaca (frosted glass)**: semua `AlertDialog.Builder.show()/create()` dialihkan ke `SfUi.show()/create()` (20 titik, diterapkan oleh `apply_theme.py`). Jendela dialog bersudut 28dp dengan garis tepi tipis. Blur bawaan Android (`setBackgroundBlurRadius`/blur-behind) tidak dipakai lagi karena dimatikan di banyak ROM; sebagai gantinya `SfFrost` memotret layar di belakang dialog (skala 1/8), mem-blur-nya lewat kode (box blur 3 lintasan), lalu menggambarnya di dalam kartu berlapis tint translusen. Hasilnya sama di semua versi Android; bila pemotretan gagal, kartu otomatis dibuat lebih pekat. Dialog "Open bundle / ZIP" teksnya diringkas.
* **Pelapor crash**: stack trace exception yang tidak tertangkap disimpan ke `files/last_crash.txt`; saat aplikasi dibuka lagi muncul dialog "Aplikasi berhenti tiba-tiba" berisi ringkasan dan tombol **Salin laporan** (untuk dikirim ke pengembang). Styling dialog glass dibungkus try/catch agar kegagalan kosmetik tidak pernah menjatuhkan aplikasi.
* **Versi**: `vrsxy-1.0` (versionName, laporan, dan versi di About/Credits). **Pengembang**: baris informasi "Versixty" di About.
* **Redaksi profesional**: 34 teks Inggris/Rusia asli ditulis ulang (`patch/strings_pro.json`, diterapkan oleh `apply_theme.py` hanya pada panggilan `w0`), teks halaman baru (Beranda/Pengaturan/Tentang/dialog keluar) dalam tiga bahasa, dan seluruh bahasa Indonesia memakai bentuk formal ("Anda").
* **Bahasa Indonesia**: `w0()` di slot ke-3 sekarang mencari teks Inggris di `assets/i18n/id.tsv` (185 kalimat; tidak ketemu → Inggris). Panduan: `assets/guide/id.txt` menggantikan `kz.txt`.

## Tampilan
Palet dari referensi: hitam `#0A0A0A`, kartu gelap `#171717`, putih, dan lime `#DFFD3B`. Efek *glass* disimulasikan: isi translucent bergradien, bingkai tipis berpendar, dan cahaya lime lembut di latar. Ini bukan blur backdrop sungguhan (tidak mengambil sampel isi di belakangnya).

## Cara pakai
```bash
./build.sh /path/ke/SF2-Bundle-Workshop.apk     # hasil: APK tanpa tanda tangan
```
Tanda tangani dengan keystore milikmu (lihat komentar di `build.sh`). APK hasil patch tidak bisa menimpa instalasi asli karena tanda tangannya berbeda; copot dulu.

## Struktur repo
```
patch/apply_theme.py   hook ke smali asli (tiap penggantian harus cocok tepat 1 kali, jika tidak berhenti)
patch/java/            UI baru: SfUi (halaman + navbar), SfSplash, SfI18n, SfGlass, SfBg
patch/assets/          terjemahan Indonesia (i18n/id.tsv, guide/id.txt)
patch/smali/           hasil kompilasi java -> smali (dibuat oleh make_smali.sh, ikut di-commit)
patch/make_smali.sh    javac -> D8 -> baksmali; butuh android.jar, D8, apktool.jar
patch/stubs/           stub kompilasi untuk kelas app yang di-obfuscate (tidak ikut ke APK)
patch/res/             vector ikon, emblem, ikon launcher
```
Ubah UI: edit `patch/java`, jalankan `make_smali.sh`, lalu `build.sh`.

## Status pengujian
Dikompilasi, dirakit, ditandatangani, dan diverifikasi (v2/v3, ID resource cocok). **Belum diuji di perangkat/emulator.**

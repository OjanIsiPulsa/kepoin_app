# CHECKLIST: KEPOIN

## Tahap 1: Fondasi & Design System
- [ ] `flutter doctor` bersih untuk Android
- [ ] Proyek dibuat dan dependensi terpasang
- [ ] Struktur folder sesuai ARCHITECTURE.md
- [ ] Font Plus Jakarta Sans terbundel, runtime fetching dimatikan
- [ ] `app_colors.dart`, tema, dan gaya kategori dibuat
- [ ] AppBar global (logo bohlam, "KEPOIN", avatar)
- [ ] Bottom Navigation kustom 3 tab
- [ ] AppCard, tombol, dan badge dibuat

## Tahap 2: Data & Logika
- [ ] 7 model dengan `toJson`/`fromJson`
- [ ] 8 kategori, 16 materi, 2–3 soal per materi
- [ ] 16 ilustrasi terdaftar di `pubspec.yaml`
- [ ] Fakta, sumber, dan lisensi gambar diverifikasi manual
- [ ] StorageService, ContentRepository, AppState
- [ ] RandomizationService beserta unit test

## Tahap 3: Alur Belajar
- [ ] Beranda
- [ ] Deep Dive dan tautan sumber
- [ ] `<queries>` intent `https` di AndroidManifest
- [ ] Kuis, feedback benar/salah, halaman skor
- [ ] Bookmark
- [ ] Navigator tab Beranda dan tombol Back

## Tahap 4: Eksplorasi, Koleksi, Admin
- [ ] Jelajah Acak dan 8 chip
- [ ] Kartu statistik dan 8 progress bar
- [ ] Segmented tab Riwayat/Tersimpan
- [ ] Empty state
- [ ] Admin: sub-nav, search, filter, tabel, editor

## Tahap 5: Pemolesan & Rilis
- [ ] Bandingkan tiap halaman dengan PRD bagian 5–7
- [ ] `flutter analyze` tanpa error dan `flutter test` lulus
- [ ] Nama dan ikon aplikasi terpasang
- [ ] `flutter build apk --release` berhasil
- [ ] Diuji di HP Android fisik
- [ ] Video demo cadangan disiapkan

## Verifikasi Visual
- [ ] UI-01 Primary `#4840E6`, background `#F7F8FC`
- [ ] UI-02 Font Plus Jakarta Sans tampil pada instalasi baru tanpa internet
- [ ] UI-03 AppBar putih setinggi 60, tidak berubah warna saat scroll
- [ ] UI-04 Tab aktif: kotak `#EAE8FF` membungkus ikon dan label
- [ ] UI-05 Kartu radius dan shadow sesuai
- [ ] UI-06 Badge kategori sesuai warna dan ikon
- [ ] UI-07 Beranda: urutan isi kartu sesuai spesifikasi
- [ ] UI-08 Jelajah Acak terpusat dan simetris
- [ ] UI-09 Bar Astronomi & Teknologi oranye
- [ ] UI-10 Tabel Admin terbaca di layar 360 dp tanpa overflow

## Black-Box Testing

### Umum
- [ ] BT-01 Instal dan buka pertama kali → tanpa crash
- [ ] BT-02 Pindah antar tab → state tidak hilang
- [ ] BT-03 Mode pesawat → semua jalan kecuali tautan sumber
- [ ] BT-04 Layar kecil dan font sistem besar → tidak overflow

### Beranda & Deep Dive
- [ ] BT-05 Sapaan, badge, judul, gambar, fakta, dan tombol tampil
- [ ] BT-06 Acak Lagi → konten berbeda
- [ ] BT-07 Buka ulang di hari yang sama → fakta tetap
- [ ] BT-08 Pelajari Lebih Lanjut → materi yang sama, tab Beranda aktif
- [ ] BT-09 Ketuk sumber → browser terbuka
- [ ] BT-10 Back dari Deep Dive → kembali ke Beranda, aplikasi tidak tertutup

### Kuis
- [ ] BT-11 Jawaban benar → gaya hijau, centang, "Benar!"
- [ ] BT-12 Jawaban salah → pilihan merah, jawaban benar hijau
- [ ] BT-13 Ketuk opsi lain setelah menjawab → tidak berubah
- [ ] BT-14 Belum menjawab → tombol lanjut nonaktif
- [ ] BT-15 "Soal X dari Y", progress, dan skor berubah benar
- [ ] BT-16 Soal terakhir → skor akhir sesuai

### Jelajah Acak
- [ ] BT-17 Acak Pengetahuan → Deep Dive tampil
- [ ] BT-18 Tiap chip → materi sesuai kategori
- [ ] BT-19 16 materi pertama tidak berulang
- [ ] BT-20 Setelah semua dibaca → materi lama muncul tanpa crash
- [ ] BT-21 Ketuk cepat berulang → halaman tidak menumpuk

### Koleksi Saya
- [ ] BT-22 Data baru → "0", "0 dari 8", "0%", dan empty state
- [ ] BT-23 Baca materi → statistik, bar, dan Riwayat bertambah
- [ ] BT-24 Selesaikan kuis → rata-rata sesuai
- [ ] BT-25 Bookmark muncul di Tersimpan; hapus → ikon ikut berubah
- [ ] BT-26 Tutup paksa lalu buka → data tetap ada

### Admin
- [ ] BT-27 Ketuk avatar → Admin terbuka; menu hamburger dapat kembali
- [ ] BT-28 Simpan form kosong → validasi
- [ ] BT-29 Tambah materi → berstatus Menunggu, tidak muncul ke pengguna
- [ ] BT-30 Verifikasi tanpa URL sumber → ditolak dengan pesan
- [ ] BT-31 Verifikasi valid → bisa muncul di Jelajah Acak
- [ ] BT-32 Search dan filter → daftar dan jumlah sesuai
- [ ] BT-33 Edit dan Hapus (dengan konfirmasi) berfungsi

## Sebelum Demo
- [ ] Hapus data aplikasi
- [ ] Siapkan 1–2 materi "Menunggu" lewat Admin
- [ ] Baterai cukup, notifikasi dimatikan
- [ ] Latih skenario: fakta → penjelasan → kuis → koleksi → admin

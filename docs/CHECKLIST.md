# CHECKLIST DEMO: KEPOIN

## 1. Teknis Dasar
- [x] Proyek Flutter dibuat & dependensi terpasang
- [x] `flutter analyze` bersih — dijalankan pada audit ini, tidak ada isu.
- [x] `flutter test` lulus — dijalankan pada audit ini, semua 15 tes lulus.
- [x] Font Plus Jakarta Sans terbundel offline — 4 file TTF dan lisensi OFL tersedia; runtime fetching dimatikan.
- [x] `flutter build apk --release` berhasil — build audit ini berhasil (50.7 MB); APK juga pernah di-install dan dibuka pada HP Android. Tidak ada perangkat Android terhubung saat audit ini.

## 2. Alur Fitur Utama (Wajib Jalan Saat Demo)
- [x] **Beranda:** fakta singkat tampil; tombol "Acak Lagi" memanggil refresh yang diuji menghasilkan materi berbeda.
- [x] **Deep Dive:** penjelasan dan navigasi kembali diuji melalui widget test. Membuka browser dari tautan sumber masih perlu tes HP.
- [x] **Kuis:** widget test menjalankan alur hingga feedback dan skor akhir; tampilan kondisi jawaban benar/salah perlu konfirmasi visual.
- [x] **Jelajah Acak:** tombol acak diuji membuka Deep Dive; pemetaan 8 chip kategori diperiksa di kode.
- [x] **Koleksi Saya:** tampilan statistik, progress, riwayat, dan bookmark diperiksa di kode; widget test memeriksa statistik dan empty state. Perubahan aktual setelah aktivitas perlu dicoba saat demo.
- [x] **Admin:** widget test mencoba tambah, edit, hapus dengan konfirmasi, verifikasi tanpa sumber (ditolak), dan verifikasi dengan URL HTTPS.

## 3. Yang Perlu Dibereskan Sebelum Demo (Prioritas)
- [ ] ❌ Isi gambar ilustrasi di `assets/images/` — folder saat ini kosong dan tampilan memakai placeholder ikon.
- [ ] ❌ Ganti ikon launcher bawaan Flutter jadi logo KEPOIN *(opsional; saat ini masih ikon bawaan)*.
- [ ] ⚠️ Perlu tes manual di HP Android — mode pesawat dan periksa crash/overflow. Tidak ada perangkat Android tersambung saat audit.
- [ ] ⚠️ Perlu tes manual di HP Android — siapkan 1–2 materi berstatus **"Menunggu"** lewat Admin untuk demo verifikasi.
- [ ] ❌ Rekam layar video demo cadangan — belum disiapkan.

## 4. Alur Latihan Demo
- [ ] ⚠️ Perlu tes manual di HP Android — reset data aplikasi (atau mulai dari kondisi bersih).
- [ ] ⚠️ Perlu tes manual di HP Android — Beranda → **Acak Lagi** → **Pelajari Lebih Lanjut (Deep Dive)**.
- [ ] ⚠️ Perlu tes manual di HP Android — kerjakan **Kuis** sampai muncul skor akhir.
- [ ] ⚠️ Perlu tes manual di HP Android — buka **Koleksi Saya**, pastikan statistik/Riwayat bertambah, lalu coba **Bookmark**.
- [ ] ⚠️ Perlu tes manual di HP Android — buka **Jelajah Acak** dan coba satu chip kategori.
- [ ] ⚠️ Perlu tes manual di HP Android — buka **Admin** dari avatar dan verifikasi materi berstatus *Menunggu*.

## Catatan Audit
- `flutter analyze`: lulus tanpa isu.
- `flutter test`: 15 tes lulus.
- `flutter build apk --release`: berhasil pada audit ini.
- Tidak ada HP Android terhubung untuk menjalankan tes mode pesawat atau mengulang demo fisik.
- Aset ilustrasi belum tersedia; ikon launcher belum diganti. Kedua hal ini tidak menggagalkan build atau tes otomatis.

# PRD: KEPOIN
**Knowledge Exploration and Progressive Interactive Network**
Prototipe demo PKM-KC · Android · Flutter & Dart

## 1. Tujuan
- Menumbuhkan rasa ingin tahu lewat microlearning pengetahuan umum.
- Alur bertahap: **Curiosity** (Fakta Singkat) → **Understanding** (Penjelasan Mendalam) → **Knowledge Check** (Kuis).
- Prototipe ringan, berjalan offline, dan siap didemokan.

## 2. Target Pengguna
Pelajar, mahasiswa, dan masyarakat umum yang ingin belajar singkat.

## 3. Ruang Lingkup
- **Termasuk:** data lokal Dart, `shared_preferences`, 8 kategori, 16 materi.
- **Tidak termasuk:** backend, MySQL, login, sinkronisasi cloud, notifikasi.

## 4. Navigasi
- Bottom Navigation 3 tab: **Beranda · Jelajah Acak · Koleksi Saya**.
- **Deep Dive** dan **Kuis** tetap menampilkan AppBar dan Bottom Navigation, dengan tab **Beranda** aktif, dari mana pun dibuka.
- **Admin** dibuka dengan mengetuk avatar. Admin punya AppBar sendiri tanpa Bottom Navigation.

## 5. Design System (WAJIB, jangan diubah)

### Warna
| Token | Nilai | Pemakaian |
|---|---|---|
| primary | `#4840E6` | tombol utama, progress, ikon aktif, logo |
| primarySoft | `#EAE8FF` | tab aktif, chip Biologi, latar dadu, badge "Mode Tambah" |
| background | `#F7F8FC` | Scaffold |
| surface | `#FFFFFF` | kartu, AppBar, Bottom Navigation |
| textPrimary | `#111827` | judul |
| textBody | `#4B5563` | isi |
| textMuted | `#6B7280` | keterangan |
| border | `#E5E7EB` | garis, track progress |
| neutralSoft | `#F3F4F6` | badge kategori netral, opsi kuis |
| chipDiscovery | `#F5F6FA` | chip Jelajah Acak |
| segmentBg | `#F1F3F9` | wadah segmented tab |
| success / successSoft | `#16A34A` / `#F0FDF4` | benar, terverifikasi |
| warningSoft / warningText | `#FFF3E0` / `#9A3412` | menunggu, skor |
| accent | `#F59E0B` | progress Astronomi & Teknologi |
| error / errorSoft | `#DC2626` / `#FEF2F2` | jawaban salah, hapus |

### Bentuk & Tipografi
- Material 3, font **Plus Jakarta Sans**.
- Kartu putih radius 20–24; opsi kuis dan kartu daftar radius 16.
- Shadow: blur 12, offset (0,4), hitam opacity 0.04.

### Badge Kategori
| Kategori | Latar | Teks & ikon | Ikon |
|---|---|---|---|
| Sains | `#FFF3E0` | `#111827` | `science_outlined` |
| Biologi | `#EAE8FF` | `#111827` | `biotech_outlined` |
| Astronomi | `#FFF3E0` | `#111827` | `public` |
| Teknologi | `#F3F4F6` | `#4840E6` | `memory` |
| Sejarah | `#F3F4F6` | `#4840E6` | `account_balance_outlined` |
| Geografi | `#F3F4F6` | `#4840E6` | `map_outlined` |
| Psikologi | `#F3F4F6` | `#4840E6` | `psychology_outlined` |
| Sehari-hari | `#F3F4F6` | `#4840E6` | `local_cafe_outlined` |

## 6. Komponen Global (halaman user)
**AppBar:** putih, tinggi 60. Kiri: kotak 32×32 radius 9 warna primary berisi bohlam putih, lalu "KEPOIN" bold 19sp. Kanan: avatar lingkaran 36×36 dengan ring biru keunguan tipis.

**Bottom Navigation:** putih, border atas `#E5E7EB`.
- Ikon: `home_outlined`, `explore_outlined`, `collections_bookmark_outlined`.
- Tab aktif: kotak `#EAE8FF` radius 14 membungkus **ikon dan label**, warna primary, semi-bold.
- Tab tidak aktif: hitam/abu gelap.

## 7. Spesifikasi Halaman

### 7.1 Beranda
1. Sapaan rata tengah, bold 24sp: "Halo! Sudah tahu\nhal baru hari ini?"
2. Kartu utama radius 24, padding 20, berurutan:
   - Badge kategori (kiri) dan ikon bookmark (kanan, sebaris)
   - Judul 22–24sp bold
   - Ilustrasi full-width, tinggi 180, radius 16
   - Fakta singkat 14–15sp, line-height 1.5
   - Tombol primary "Pelajari Lebih Lanjut →", tinggi 48–50, radius 12–14
   - Jarak 10
   - Tombol outline "Acak Lagi" dengan ikon shuffle

Fakta hari ini tetap sama pada tanggal yang sama, kecuali "Acak Lagi" ditekan.

### 7.2 Deep Dive
Satu kartu putih radius 24, padding 20, dapat di-scroll:
badge kategori (dan bookmark di kanan) → judul → ilustrasi radius 16 → paragraf penjelasan (14–15sp, line-height 1.6, jarak antarparagraf lega) → sumber referensi → tombol "Mulai Kuis →".

### 7.3 Knowledge Check
- Di luar kartu: "Soal 1 dari 3" (13sp) di kiri, pill `#FFF3E0` berisi bintang dan "Skor: X" di kanan.
- Progress linear tinggi 6, rounded. Nilai = nomor soal / jumlah soal.
- Pertanyaan bold 20–22sp, rata kiri.
- 4 kartu opsi A–D: gap 12, padding 16, radius 16, border tipis, kotak huruf 32×32 radius 8.
- **Benar:** border hijau 1.5, latar `successSoft`, kotak huruf hijau dengan teks putih, ikon centang di kanan.
- **Salah:** opsi terpilih bergaya merah dengan ikon silang, opsi benar tetap ditandai hijau.
- Kartu feedback radius 16: ikon dalam lingkaran, judul "Benar!" atau "Belum tepat", lalu penjelasan.
- Jawaban terkunci setelah dipilih.
- Tombol "Soal Berikutnya →"; di soal terakhir "Lihat Skor".
- Skor = jumlah benar / soal yang sudah dijawab × 100 (0 sebelum menjawab).
- Skor akhir: kartu putih sederhana berisi skor, jumlah benar, dan tombol "Kembali ke Beranda".

### 7.4 Jelajah Acak
- Tengah: lingkaran 92 warna `#EAE8FF` berisi ikon dadu garis ungu tua/navy.
- Judul 24sp: "Temukan Pengetahuan\nTak Terduga"
- Subjudul 14sp: "Satu ketukan untuk fakta baru yang bikin\nkamu bilang \"wah, baru tahu!\""
- Tombol primary full-width, tinggi 54, radius 14: ikon dadu + "Acak Pengetahuan"
- Bawah: kartu radius 20, padding 16, teks "Atau pilih langsung dari 8 kategori", lalu `Wrap` 8 chip pill `#F5F6FA` dengan ikon primary.

### 7.5 Koleksi Saya
- Judul "Koleksi Saya" 24sp, kiri.
- Kartu statistik radius 20, padding 18:
  - 3 kolom berpemisah vertikal: **Materi Dibaca** (primary, 22sp), **Kategori Dijelajahi** "x dari 8" (hitam, 20sp), **Rata-rata Skor Kuis** (`#9A3412`, 22sp).
  - Garis horizontal, subjudul "Materi per Kategori" 15sp.
  - 8 baris: nama, bar tinggi 8, jumlah dibaca. Bar = dibaca / total verified. Astronomi & Teknologi oranye, lainnya ungu.
- Segmented tab "Riwayat" | "Tersimpan": wadah `#F1F3F9`, radius 12, padding 4; tab aktif putih dengan shadow.
- Kartu daftar radius 16, padding 16: badge kecil + tanggal ("16 Des 2026"), lalu judul 15–16sp dan `chevron_right`.
- Empty state bila belum ada data.

### 7.6 KEPOIN Admin (Opsional)
1. AppBar: hamburger, logo + "KEPOIN Admin", avatar. Hamburger berisi "Kembali ke Aplikasi".
2. Sub-navigasi: Dashboard, **Konten** (aktif: pill `#EAE8FF`), Kuis, Kategori. Selain Konten menampilkan "Segera hadir".
3. "Kelola Konten" (bold 22sp) dan pill "+ Tambah Konten".
4. Search: "Cari judul atau kategori..."
5. Filter: "Semua (n)", "Menunggu (n)", "Terverifikasi (n)". Aktif: primary teks putih; lainnya outline.
6. Kartu tabel: Judul, Kategori, Status, Aksi.
   - Terverifikasi: pill hijau teks putih. Menunggu: pill krem teks `#9A3412`.
   - Aksi: "Verifikasi" (hanya Menunggu), Edit, Hapus (merah, dengan konfirmasi).
7. Kartu "Editor Konten" dengan badge "Mode Tambah" ("Mode Edit" saat mengedit): Judul, Fakta Singkat, Penjelasan, Kategori, Sumber (URL), tombol Simpan.

Materi baru berstatus `draft`. Verifikasi mensyaratkan URL sumber terisi.

## 8. User Flow
1. Beranda → Pelajari Lebih Lanjut → Deep Dive → Mulai Kuis → Skor.
2. Jelajah Acak → tombol/chip → Deep Dive → Kuis.
3. Koleksi Saya → ketuk kartu → Deep Dive.
4. Avatar → Admin → tambah → verifikasi.

## 9. Skema Data
| Model | Field |
|---|---|
| Category | id, name, description |
| KnowledgeContent | id, categoryId, title, fact, explanation, image, sourceUrl, status |
| Quiz | id, knowledgeId, question |
| QuizOption | id, quizId, optionText, isCorrect, explanation |
| UserHistory | id, knowledgeId, viewedAt |
| QuizAttempt | id, quizId, score, answeredAt |
| Bookmark | id, knowledgeId |

- Satu `Quiz` = satu soal; 2–3 soal per materi, 4 opsi, 1 benar.
- `status`: `draft` (tampil "Menunggu") atau `verified` (tampil "Terverifikasi").
- `QuizAttempt.score`: 100 atau 0. Rata-rata = rata-rata seluruh attempt.
- `image`: path aset lokal.

## 10. Aturan Randomization Engine
1. Ambil hanya konten `verified`.
2. Pisahkan yang belum ada di `UserHistory`.
3. Jika semua sudah dibaca, kandidat = maksimal 4 yang paling lama tidak dibaca.
4. Hitung paparan per kategori.
5. Pilih kategori berkandidat dengan paparan paling sedikit (seri: acak; kosong: lewati).
6. Pilih 1 konten acak dari kategori itu.
7. Simpan ke `UserHistory`.

Tambahan: "Acak Lagi" tidak mengulang konten yang sedang tampil bila ada kandidat lain. Chip kategori membatasi kandidat ke kategori itu. Konten dihitung dibaca sejak ditampilkan.

## 11. Materi Awal
| Kategori | Materi 1 | Materi 2 |
|---|---|---|
| Sains | Mengapa langit berwarna biru? | Mengapa es mengapung? |
| Biologi | DNA | Fotosintesis |
| Astronomi | Perjalanan cahaya Matahari | Hari di Venus |
| Teknologi | Cara kerja GPS | Cara kerja QR Code |
| Sejarah | Proklamasi 1945 | Candi Borobudur |
| Geografi | Zona waktu Indonesia | Palung Mariana |
| Psikologi | Kurva lupa Ebbinghaus | Efek plasebo |
| Sehari-hari | Apel menjadi cokelat | Bawang membuat menangis |

Fakta, sumber, dan lisensi gambar wajib diperiksa manual oleh tim.

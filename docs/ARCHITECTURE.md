# ARCHITECTURE: KEPOIN

## 1. Prinsip
- Sederhana dan cukup untuk demo. Tanpa BLoC, code generation, atau lapisan berlebih.
- Alur satu arah: **Screen → AppState → Service → Data**.
- Tampilan mengikuti PRD bagian 5–7 secara ketat.

## 2. Dependensi
```bash
flutter pub add provider shared_preferences url_launcher google_fonts intl
```

### Font offline
- Unduh Plus Jakarta Sans (Regular, Medium, SemiBold, Bold) ke `assets/fonts/google/`, dengan nama file asli seperti `PlusJakartaSans-Regular.ttf`.
- Daftarkan folder tersebut di bagian `assets:` pada `pubspec.yaml`.
- Set `GoogleFonts.config.allowRuntimeFetching = false;` sebelum `runApp`.

### Gambar
16 ilustrasi lokal di `assets/images/`. Sediakan placeholder (ikon kategori di atas warna lembut) bila gambar gagal dimuat.

## 3. Struktur Folder
```text
lib/
├── main.dart
├── app.dart
├── theme/
│   ├── app_colors.dart
│   ├── app_theme.dart
│   └── category_style.dart      # warna dan ikon per kategori
├── models/
│   ├── category.dart
│   ├── knowledge_content.dart
│   ├── quiz.dart
│   ├── quiz_option.dart
│   ├── user_history.dart
│   ├── quiz_attempt.dart
│   └── bookmark.dart
├── data/
│   ├── dummy_categories.dart
│   ├── dummy_contents.dart
│   └── dummy_quizzes.dart
├── services/
│   ├── storage_service.dart
│   ├── content_repository.dart
│   ├── randomization_service.dart
│   └── app_state.dart
├── screens/
│   ├── main_shell.dart
│   ├── home_screen.dart
│   ├── deep_dive_screen.dart
│   ├── quiz_screen.dart
│   ├── quiz_result_screen.dart
│   ├── discovery_screen.dart
│   ├── collection_screen.dart
│   └── admin/
│       ├── admin_screen.dart
│       └── widgets/
│           ├── admin_app_bar.dart
│           ├── admin_sub_nav.dart
│           ├── content_table.dart
│           └── content_editor.dart
└── widgets/
    ├── kepoin_app_bar.dart
    ├── kepoin_bottom_nav.dart
    ├── app_card.dart
    ├── primary_button.dart
    ├── secondary_button.dart
    ├── category_badge.dart
    ├── category_chip.dart
    ├── illustration.dart
    ├── bookmark_button.dart
    ├── quiz_header.dart
    ├── quiz_option_tile.dart
    ├── feedback_card.dart
    ├── stats_card.dart
    ├── category_progress_row.dart
    ├── segmented_tabs.dart
    ├── history_card.dart
    └── empty_state.dart
```

## 4. Tanggung Jawab
| Lapisan | Boleh | Tidak boleh |
|---|---|---|
| models | field, `toJson`/`fromJson` | import Flutter UI |
| data | data dummy | logika |
| services | logika dan penyimpanan | membuat widget |
| screens | menyusun UI, navigasi | akses `shared_preferences` |
| widgets | UI reusable lewat parameter | logika bisnis |

## 5. Navigasi
- `MainShell` memegang satu `Scaffold` berisi `KepoinAppBar`, `IndexedStack`, dan `KepoinBottomNav`.
- Tab Beranda memiliki `Navigator` sendiri untuk Deep Dive, Kuis, dan Skor, sehingga AppBar dan Bottom Navigation tetap tampil.
- Membuka materi dari tab lain: pindah ke tab Beranda, lalu push Deep Dive.
- Mengetuk tab Beranda saat di Deep Dive/Kuis kembali ke halaman awal Beranda.
- Tombol Back Android mundur di navigator Beranda dulu (`PopScope`).
- Admin di-push ke root navigator (layar penuh).

## 6. Komponen Kustom
- **Bottom Navigation:** buat widget sendiri. `NavigationBar` bawaan hanya memberi indikator di belakang ikon, sedangkan spesifikasi meminta kotak yang membungkus ikon dan label.
- **AppCard:** `Container` dengan `BoxShadow(color: Color(0x0A000000), blurRadius: 12, offset: Offset(0, 4))`.
- **Segmented tab:** widget sendiri, bukan `TabBar` bawaan.

## 7. Tema
- Semua warna di `app_colors.dart`; screen tidak menulis kode hex.
- `ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(primary: AppColors.primary, surface: AppColors.surface)`
- `scaffoldBackgroundColor: AppColors.background`
- `textTheme: GoogleFonts.plusJakartaSansTextTheme()`
- `AppBar`: putih, `surfaceTintColor: Colors.transparent`, `toolbarHeight: 60`.

## 8. State & Penyimpanan
- Satu `AppState extends ChangeNotifier`: konten, history, attempts, bookmarks, fakta harian.
- State lokal (opsi terpilih, indeks soal, filter, pencarian) memakai `StatefulWidget`.
- Key `shared_preferences`: `contents`, `user_history`, `quiz_attempts`, `bookmarks`, `daily_content`.
- `contents` diisi dari data dummy pada peluncuran pertama agar Admin bisa mengedit dan menghapus.
- History atau bookmark yang merujuk materi terhapus diabaikan.
- Data rusak menghasilkan nilai awal, bukan crash.

## 9. RandomizationService
Kelas Dart murni dengan `Random` yang diinjeksi.

```dart
KnowledgeContent? pick({
  required List<KnowledgeContent> contents,
  required List<UserHistory> history,
  String? categoryId,
  String? excludeId,
});
```
Hasil `null` menampilkan empty state. Aturan lengkap ada di PRD bagian 10.

## 10. Konvensi Penamaan
- File `snake_case.dart`, class `PascalCase`, variabel `camelCase`, privat `_`.
- ID berprefiks: `cat_sains`, `k_001`, `q_001`, `o_001`.
- Kode berbahasa Inggris, teks UI berbahasa Indonesia.

## 11. Instruksi untuk AI Coding Assistant
1. Jangan mengubah tata letak, palet, atau gaya visual di PRD. Jika ada yang belum diatur atau bertentangan, tanyakan.
2. `main.dart` hanya inisialisasi dan `runApp` (maksimal sekitar 30 baris).
3. Satu file untuk satu screen atau widget utama; pecah bila melewati sekitar 250 baris.
4. Gunakan ulang komponen di `widgets/`.
5. Kerjakan satu tahap CHECKLIST.md per sesi.
6. Jangan menambah backend, database, login, atau package tanpa persetujuan.
7. Jangan mengarang fakta atau URL; tandai `TODO: verifikasi`.
8. Jalankan `flutter analyze` setelah setiap perubahan.
9. Sebutkan file yang dibuat atau diubah.

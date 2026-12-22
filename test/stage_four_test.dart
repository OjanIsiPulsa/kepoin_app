import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kepoin_app/app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Discovery opens a picked item in the home navigator', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Jelajah Acak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acak Pengetahuan'));
    await tester.pumpAndSettle();

    expect(find.text('Sumber referensi'), findsOneWidget);
    expect(find.text('KEPOIN'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);
  });

  testWidgets('Collection displays stats and saved-content empty state', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Koleksi Saya'));
    await tester.pumpAndSettle();
    expect(find.text('Materi Dibaca'), findsOneWidget);
    expect(find.text('Materi per Kategori'), findsOneWidget);

    await tester.tap(find.text('Tersimpan'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada materi tersimpan'), findsOneWidget);
  });

  testWidgets('Admin opens full-screen and fits a 360dp viewport', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Buka profil'));
    await tester.pumpAndSettle();

    expect(find.text('KEPOIN Admin'), findsOneWidget);
    expect(find.text('Kelola Konten'), findsOneWidget);
    expect(find.textContaining('Terverifikasi ('), findsOneWidget);

    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Mode Tambah'), findsOneWidget);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Konten Baru Uji',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Fakta singkat uji.',
    );
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'Penjelasan untuk konten uji.',
    );
    await tester.ensureVisible(find.text('Simpan Konten'));
    await tester.tap(find.text('Simpan Konten'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Konten Baru Uji');
    await tester.pumpAndSettle();
    expect(find.text('Menunggu'), findsOneWidget);
    await tester.tap(find.text('Verifikasi'));
    await tester.pumpAndSettle();
    expect(find.textContaining('URL sumber HTTPS'), findsOneWidget);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Mode Edit'), findsOneWidget);
    await tester.enterText(
      find.byType(TextFormField).last,
      'https://example.org/source',
    );
    await tester.ensureVisible(find.text('Simpan Konten'));
    await tester.tap(find.text('Simpan Konten'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Verifikasi'));
    await tester.pumpAndSettle();
    expect(find.text('Menunggu'), findsNothing);

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Hapus konten?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('Konten Baru Uji'), findsNWidgets(2));

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus').last);
    await tester.pumpAndSettle();
    expect(find.text('Konten Baru Uji'), findsOneWidget);
    expect(find.text('Tidak ada konten yang cocok.'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu admin'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kembali ke Aplikasi'));
    await tester.pumpAndSettle();
    expect(find.text('KEPOIN'), findsOneWidget);
  });

  testWidgets('Admin layout remains usable with large system text', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    tester.binding.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(
      tester.binding.platformDispatcher.clearTextScaleFactorTestValue,
    );
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Buka profil'));
    await tester.pumpAndSettle();

    expect(find.text('Kelola Konten'), findsOneWidget);
    expect(find.text('Tambah'), findsOneWidget);
  });
}

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(360, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

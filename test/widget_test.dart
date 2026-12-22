// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kepoin_app/app.dart';
import 'package:kepoin_app/services/app_state.dart';
import 'package:kepoin_app/widgets/feedback_card.dart';
import 'package:kepoin_app/widgets/quiz_option_tile.dart';

void main() {
  testWidgets('Main shell displays its tabs', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());

    await tester.pumpAndSettle();
    expect(find.text('KEPOIN'), findsOneWidget);
    expect(find.text('Jelajah Acak'), findsOneWidget);
    expect(find.text('Koleksi Saya'), findsOneWidget);

    await tester.tap(find.text('Koleksi Saya'));
    await tester.pumpAndSettle();
    expect(find.text('Koleksi Saya'), findsNWidgets(2));
  });

  testWidgets('Learning flow stays inside the home navigator', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const KepoinApp());
    await tester.pumpAndSettle();

    final appState = Provider.of<AppState>(
      tester.element(find.text('Pelajari Lebih Lanjut →')),
      listen: false,
    );
    final dailyContentId = appState.dailyContent!.id;
    expect(appState.history, isEmpty);

    await tester.ensureVisible(find.text('Pelajari Lebih Lanjut →'));
    await tester.tap(find.text('Pelajari Lebih Lanjut →'));
    await tester.pumpAndSettle();
    expect(find.text('Sumber referensi'), findsOneWidget);
    expect(
      appState.history.map((entry) => entry.knowledgeId),
      contains(dailyContentId),
    );

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Pelajari Lebih Lanjut →'), findsOneWidget);

    await tester.ensureVisible(find.text('Pelajari Lebih Lanjut →'));
    await tester.tap(find.text('Pelajari Lebih Lanjut →'));
    await tester.pumpAndSettle();
    for (
      var scroll = 0;
      scroll < 4 && tester.getTopLeft(find.text('Mulai Kuis →')).dy > 650;
      scroll++
    ) {
      await tester.dragFrom(const Offset(180, 600), const Offset(0, -500));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Mulai Kuis →'));
    await tester.pumpAndSettle();
    expect(find.text('Soal 1 dari 5'), findsOneWidget);

    for (var questionIndex = 0; questionIndex < 5; questionIndex++) {
      await tester.ensureVisible(find.byType(QuizOptionTile).first);
      await tester.tap(find.byType(QuizOptionTile).first);
      await tester.pumpAndSettle();
      expect(find.byType(FeedbackCard), findsOneWidget);

      final nextAction = questionIndex == 4
          ? 'Lihat Skor'
          : 'Soal Berikutnya →';
      final nextActionFinder = find.text(nextAction);
      await tester.ensureVisible(nextActionFinder);
      for (
        var scroll = 0;
        scroll < 3 && tester.getCenter(nextActionFinder).dy > 650;
        scroll++
      ) {
        await tester.dragFrom(const Offset(180, 600), const Offset(0, -200));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(nextAction));
      await tester.pumpAndSettle();
    }

    expect(find.text('Kuis selesai!'), findsOneWidget);
    expect(find.text('Kembali ke Beranda'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Pelajari Lebih Lanjut →'), findsOneWidget);
  });
}

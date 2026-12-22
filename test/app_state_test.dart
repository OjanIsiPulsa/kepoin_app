import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kepoin_app/models/user_history.dart';
import 'package:kepoin_app/services/app_state.dart';
import 'package:kepoin_app/services/randomization_service.dart';
import 'package:kepoin_app/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'daily content persists for the day until explicitly refreshed',
    () async {
      SharedPreferences.setMockInitialValues({});
      final storage = StorageService();
      final today = DateTime(2026, 12, 22, 10);
      final firstState = _newState(storage, today);
      await firstState.initialize();
      final initialContentId = firstState.dailyContent?.id;

      final restoredState = _newState(storage, today);
      await restoredState.initialize();
      expect(restoredState.dailyContent?.id, initialContentId);

      final refreshed = await restoredState.refreshDailyContent();
      expect(refreshed, isNotNull);
      expect(refreshed?.id, isNot(initialContentId));

      final refreshedState = _newState(storage, today);
      await refreshedState.initialize();
      expect(refreshedState.dailyContent?.id, refreshed?.id);

      firstState.dispose();
      restoredState.dispose();
      refreshedState.dispose();
    },
  );

  test('selecting content does not mark it read until it is opened', () async {
    SharedPreferences.setMockInitialValues({});
    final state = _newState(StorageService(), DateTime(2026, 12, 22, 10));
    await state.initialize();

    expect(state.history, isEmpty);

    await state.refreshDailyContent();
    expect(state.history, isEmpty);

    final selected = await state.pickRandomContent();
    expect(selected, isNotNull);
    expect(state.history, isEmpty);

    final content = selected!;
    await state.markViewed(content.id);
    expect(
      state.history.map((entry) => entry.knowledgeId),
      contains(content.id),
    );

    state.dispose();
  });

  test(
    'legacy random picks are cleared once, then real reads persist',
    () async {
      final oldEntry = UserHistory(
        id: 'legacy_history',
        knowledgeId: 'k_001',
        viewedAt: DateTime(2026, 12, 21),
      );
      SharedPreferences.setMockInitialValues({
        StorageService.userHistoryKey: jsonEncode([oldEntry.toJson()]),
      });

      final storage = StorageService();
      final state = _newState(storage, DateTime(2026, 12, 22, 10));
      await state.initialize();
      expect(state.history, isEmpty);

      await state.markViewed('k_001');
      final restoredState = _newState(storage, DateTime(2026, 12, 22, 11));
      await restoredState.initialize();
      expect(
        restoredState.history.map((entry) => entry.knowledgeId),
        contains('k_001'),
      );
      expect(
        restoredState.history.any((entry) => entry.id == 'legacy_history'),
        isFalse,
      );

      state.dispose();
      restoredState.dispose();
    },
  );
}

AppState _newState(StorageService storage, DateTime now) => AppState(
  storage: storage,
  randomizationService: RandomizationService(random: Random(7)),
  clock: () => now,
);

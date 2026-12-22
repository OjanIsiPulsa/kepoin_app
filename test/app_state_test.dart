import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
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
}

AppState _newState(StorageService storage, DateTime now) => AppState(
  storage: storage,
  randomizationService: RandomizationService(random: Random(7)),
  clock: () => now,
);

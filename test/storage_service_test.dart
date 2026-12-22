import 'package:flutter_test/flutter_test.dart';
import 'package:kepoin_app/models/knowledge_content.dart';
import 'package:kepoin_app/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('returns fallback data when stored JSON is malformed', () async {
    SharedPreferences.setMockInitialValues({
      StorageService.contentsKey: '{invalid',
      StorageService.dailyContentKey: '{invalid',
    });
    final storage = StorageService();
    const fallback = [
      KnowledgeContent(
        id: 'k_fallback',
        categoryId: 'cat_sains',
        title: 'Fallback',
        fact: '',
        explanation: '',
        image: '',
        sourceUrl: '',
        status: 'verified',
      ),
    ];

    expect(await storage.loadContents(fallback: fallback), fallback);
    expect(await storage.loadDailyContent(), isNull);
  });
}

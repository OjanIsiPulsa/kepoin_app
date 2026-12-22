import '../data/dummy_contents.dart';
import '../models/knowledge_content.dart';
import 'storage_service.dart';

class ContentRepository {
  const ContentRepository({required this.storage});

  final StorageService storage;

  Future<List<KnowledgeContent>> loadContents() async {
    final hasStoredContents = await storage.containsKey(
      StorageService.contentsKey,
    );
    final contents = await storage.loadContents(fallback: dummyContents);
    if (!hasStoredContents) {
      await storage.saveContents(contents);
    }
    return contents;
  }

  Future<void> saveContents(List<KnowledgeContent> contents) =>
      storage.saveContents(contents);
}

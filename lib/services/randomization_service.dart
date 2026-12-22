import 'dart:math';

import '../models/knowledge_content.dart';
import '../models/user_history.dart';

class RandomizationService {
  RandomizationService({required this.random});

  final Random random;

  KnowledgeContent? pick({
    required List<KnowledgeContent> contents,
    required List<UserHistory> history,
    String? categoryId,
    String? excludeId,
  }) {
    var verifiedContents = contents
        .where(
          (content) =>
              content.status == 'verified' &&
              (categoryId == null || content.categoryId == categoryId),
        )
        .toList();
    if (verifiedContents.isEmpty) {
      return null;
    }
    if (excludeId != null && verifiedContents.length > 1) {
      final alternatives = verifiedContents
          .where((content) => content.id != excludeId)
          .toList();
      if (alternatives.isNotEmpty) {
        verifiedContents = alternatives;
      }
    }

    final viewedContentIds = history.map((entry) => entry.knowledgeId).toSet();
    var candidates = verifiedContents
        .where((content) => !viewedContentIds.contains(content.id))
        .toList();

    if (candidates.isEmpty) {
      final lastViewedAt = <String, DateTime>{};
      for (final entry in history) {
        final previous = lastViewedAt[entry.knowledgeId];
        if (previous == null || entry.viewedAt.isAfter(previous)) {
          lastViewedAt[entry.knowledgeId] = entry.viewedAt;
        }
      }

      verifiedContents.sort((first, second) {
        final dateComparison = lastViewedAt[first.id]!.compareTo(
          lastViewedAt[second.id]!,
        );
        return dateComparison != 0
            ? dateComparison
            : first.id.compareTo(second.id);
      });
      candidates = verifiedContents.take(4).toList();
    }

    final exposureByCategory = <String, int>{};
    for (final entry in history) {
      final viewedContent = _findContent(contents, entry.knowledgeId);
      if (viewedContent != null) {
        exposureByCategory.update(
          viewedContent.categoryId,
          (count) => count + 1,
          ifAbsent: () => 1,
        );
      }
    }

    final minimumExposure = candidates
        .map((content) => exposureByCategory[content.categoryId] ?? 0)
        .reduce(min);
    final leastExposedCategories = candidates
        .where(
          (content) =>
              (exposureByCategory[content.categoryId] ?? 0) == minimumExposure,
        )
        .map((content) => content.categoryId)
        .toSet()
        .toList();
    final selectedCategory =
        leastExposedCategories[random.nextInt(leastExposedCategories.length)];
    final categoryCandidates = candidates
        .where((content) => content.categoryId == selectedCategory)
        .toList();

    return categoryCandidates[random.nextInt(categoryCandidates.length)];
  }

  KnowledgeContent? _findContent(
    List<KnowledgeContent> contents,
    String contentId,
  ) {
    for (final content in contents) {
      if (content.id == contentId) {
        return content;
      }
    }
    return null;
  }
}

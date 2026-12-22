import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_categories.dart';
import '../models/knowledge_content.dart';
import '../models/user_history.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/category_progress_row.dart';
import '../widgets/empty_state.dart';
import '../widgets/history_card.dart';
import '../widgets/segmented_tabs.dart';
import '../widgets/stats_card.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key, required this.onOpenContent});

  final ValueChanged<KnowledgeContent> onOpenContent;

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final contentById = {
      for (final content in state.contents) content.id: content,
    };
    final readIds = state.history.map((entry) => entry.knowledgeId).toSet();
    final readContents = state.contents
        .where((content) => readIds.contains(content.id))
        .toList();
    final exploredCategories = readContents
        .map((content) => content.categoryId)
        .toSet()
        .length;
    final averageScore = state.quizAttempts.isEmpty
        ? 0
        : (state.quizAttempts
                  .map((attempt) => attempt.score)
                  .reduce((a, b) => a + b) /
              state.quizAttempts.length)
            .round();
    final history = state.history.toList()
      ..sort((a, b) => b.viewedAt.compareTo(a.viewedAt));
    final bookmarks = state.bookmarks
        .map((bookmark) => contentById[bookmark.knowledgeId])
        .whereType<KnowledgeContent>()
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Koleksi Saya',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        StatsCard(
          contentsRead: readIds.length,
          categoriesExplored: exploredCategories,
          averageQuizScore: averageScore,
          categoryBreakdown: Column(
            children: [
              for (final category in dummyCategories)
                CategoryProgressRow(
                  categoryName: category.name,
                  readCount: readContents
                      .where((content) => content.categoryId == category.id)
                      .length,
                  totalCount: state.contents
                      .where(
                        (content) =>
                            content.categoryId == category.id &&
                            content.status == 'verified',
                      )
                      .length,
                  color:
                      category.id == 'cat_astronomi' ||
                          category.id == 'cat_teknologi'
                      ? AppColors.accent
                      : AppColors.primary,
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SegmentedTabs(
          tabs: const ['Riwayat', 'Tersimpan'],
          selectedIndex: _selectedTab,
          onChanged: (index) => setState(() => _selectedTab = index),
        ),
        const SizedBox(height: 14),
        _selectedTab == 0
            ? _buildHistoryContents(history, contentById)
            : _buildBookmarkedContents(bookmarks),
      ],
    );
  }

  Widget _buildHistoryContents(
    List<UserHistory> history,
    Map<String, KnowledgeContent> contentById,
  ) {
    if (history.isEmpty) {
      return const EmptyState(
        title: 'Belum ada riwayat',
        message: 'Materi yang kamu buka akan muncul di sini.',
        icon: Icons.history_rounded,
      );
    }

    return Column(
      children: [
        for (final entry in history)
          if (contentById[entry.knowledgeId] case final content?)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: HistoryCard(
                title: content.title,
                category: _categoryName(content.categoryId),
                dateLabel: _formatDate(entry.viewedAt),
                onTap: () => widget.onOpenContent(content),
              ),
            ),
      ],
    );
  }

  Widget _buildBookmarkedContents(List<KnowledgeContent> bookmarks) {
    if (bookmarks.isEmpty) {
      return const EmptyState(
        title: 'Belum ada materi tersimpan',
        message: 'Tekan ikon bookmark pada materi untuk menyimpannya.',
        icon: Icons.bookmark_border_rounded,
      );
    }

    return Column(
      children: [
        for (final content in bookmarks)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: HistoryCard(
              title: content.title,
              category: _categoryName(content.categoryId),
              dateLabel: 'Tersimpan',
              onTap: () => widget.onOpenContent(content),
            ),
          ),
      ],
    );
  }

  String _categoryName(String categoryId) => dummyCategories
      .where((category) => category.id == categoryId)
      .firstOrNull
      ?.name ?? 'Lainnya';

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

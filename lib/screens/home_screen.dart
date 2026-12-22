import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_categories.dart';
import '../models/knowledge_content.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/category_badge.dart';
import '../widgets/illustration.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import 'deep_dive_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final content = state.dailyContent;
    final category = content == null
        ? null
        : dummyCategories
              .where((item) => item.id == content.categoryId)
              .firstOrNull
              ?.name;
    final isBookmarked =
        content != null &&
        state.bookmarks.any((item) => item.knowledgeId == content.id);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Halo! Sudah tahu\nhal baru hari ini?',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        if (content == null)
          const AppCard(
            child: Text(
              'Belum ada materi yang tersedia. Coba lagi nanti.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
          )
        else
          AnimatedSize(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeInOutCubic,
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              reverseDuration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.025),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: _DailyContentCard(
                key: ValueKey(content.id),
                content: content,
                category: category ?? 'Lainnya',
                isBookmarked: isBookmarked,
                onBookmark: () => state.toggleBookmark(content.id),
                onLearnMore: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => DeepDiveScreen(content: content),
                  ),
                ),
                onRefresh: () => state.refreshDailyContent(),
              ),
            ),
          ),
      ],
    );
  }
}

class _DailyContentCard extends StatelessWidget {
  const _DailyContentCard({
    super.key,
    required this.content,
    required this.category,
    required this.isBookmarked,
    required this.onBookmark,
    required this.onLearnMore,
    required this.onRefresh,
  });

  final KnowledgeContent content;
  final String category;
  final bool isBookmarked;
  final VoidCallback onBookmark;
  final VoidCallback onLearnMore;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      borderRadius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryBadge(category: category),
              const Spacer(),
              BookmarkButton(isBookmarked: isBookmarked, onPressed: onBookmark),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              height: 1.25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Illustration(imagePath: content.image, category: category),
          const SizedBox(height: 16),
          Text(
            content.fact,
            style: const TextStyle(
              color: AppColors.textBody,
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            label: 'Pelajari Lebih Lanjut →',
            onPressed: onLearnMore,
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            label: 'Acak Lagi',
            icon: Icons.shuffle_rounded,
            onPressed: onRefresh,
          ),
        ],
      ),
    );
  }
}

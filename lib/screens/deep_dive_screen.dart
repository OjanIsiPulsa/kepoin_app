import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/dummy_categories.dart';
import '../data/dummy_quizzes.dart';
import '../models/knowledge_content.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/category_badge.dart';
import '../widgets/illustration.dart';
import '../widgets/primary_button.dart';
import 'quiz_screen.dart';

class DeepDiveScreen extends StatefulWidget {
  const DeepDiveScreen({super.key, required this.content});

  final KnowledgeContent content;

  @override
  State<DeepDiveScreen> createState() => _DeepDiveScreenState();
}

class _DeepDiveScreenState extends State<DeepDiveScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _markViewed();
    });
  }

  Future<void> _markViewed() async {
    try {
      await context.read<AppState>().markViewed(widget.content.id);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan riwayat materi: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final content = widget.content;
    final category = dummyCategories
        .where((item) => item.id == content.categoryId)
        .firstOrNull
        ?.name;
    final isBookmarked = state.bookmarks.any(
      (item) => item.knowledgeId == content.id,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        AppCard(
          padding: const EdgeInsets.all(20),
          borderRadius: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryBadge(category: category ?? 'Lainnya'),
                  const Spacer(),
                  BookmarkButton(
                    isBookmarked: isBookmarked,
                    onPressed: () => state.toggleBookmark(content.id),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                content.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Illustration(
                imagePath: content.image,
                category: category ?? 'Lainnya',
              ),
              const SizedBox(height: 20),
              Text(
                content.explanation,
                style: const TextStyle(
                  color: AppColors.textBody,
                  fontSize: 15,
                  height: 1.65,
                ),
              ),
              const SizedBox(height: 20),
              _SourceLink(url: content.sourceUrl),
              const SizedBox(height: 22),
              PrimaryButton(
                label: 'Mulai Kuis →',
                onPressed: () => _startQuiz(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _startQuiz(BuildContext context) {
    final quizzes = dummyQuizzes
        .where((quiz) => quiz.knowledgeId == widget.content.id)
        .toList();
    if (quizzes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kuis untuk materi ini belum tersedia.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(content: widget.content, quizzes: quizzes),
      ),
    );
  }
}

class _SourceLink extends StatelessWidget {
  const _SourceLink({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sumber referensi',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextButton.icon(
          onPressed: () => _openSource(context),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: Alignment.centerLeft,
            foregroundColor: AppColors.primary,
          ),
          icon: const Icon(Icons.open_in_new_rounded, size: 17),
          label: Text(
            url,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }

  Future<void> _openSource(BuildContext context) async {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tautan sumber tidak valid.')),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tautan sumber tidak dapat dibuka.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal membuka tautan: ${error.message}')),
        );
      }
    }
  }
}

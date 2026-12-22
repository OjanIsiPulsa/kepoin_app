import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({
    super.key,
    required this.correctAnswers,
    required this.questionCount,
  });

  final int correctAnswers;
  final int questionCount;

  int get score =>
      questionCount == 0 ? 0 : ((correctAnswers / questionCount) * 100).round();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
      children: [
        AppCard(
          padding: const EdgeInsets.all(24),
          borderRadius: 24,
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: AppColors.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events_outlined,
                  color: AppColors.primary,
                  size: 38,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Kuis selesai!',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$score',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'SKOR',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '$correctAnswers dari $questionCount jawaban benar',
                style: const TextStyle(
                  color: AppColors.textBody,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Kembali ke Beranda',
                onPressed: () => Navigator.of(
                  context,
                ).popUntil((route) => route.isFirst),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class QuizHeader extends StatelessWidget {
  const QuizHeader({
    super.key,
    required this.questionNumber,
    required this.questionCount,
    required this.score,
  });

  final int questionNumber;
  final int questionCount;
  final int score;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Soal $questionNumber dari $questionCount',
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.warningSoft,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star_rounded, color: AppColors.accent, size: 17),
              const SizedBox(width: 5),
              Text(
                'Skor: $score',
                style: const TextStyle(
                  color: AppColors.warningText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

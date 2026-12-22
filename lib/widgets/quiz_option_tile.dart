import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    super.key,
    required this.letter,
    required this.label,
    required this.isCorrect,
    required this.isSelected,
    required this.hasAnswered,
    required this.onTap,
  });

  final String letter;
  final String label;
  final bool isCorrect;
  final bool isSelected;
  final bool hasAnswered;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final correctState = hasAnswered && isCorrect;
    final incorrectState = hasAnswered && isSelected && !isCorrect;
    final borderColor = correctState
        ? AppColors.success
        : incorrectState
        ? AppColors.error
        : AppColors.border;
    final backgroundColor = correctState
        ? AppColors.successSoft
        : incorrectState
        ? AppColors.errorSoft
        : AppColors.surface;
    final letterColor = correctState
        ? AppColors.success
        : incorrectState
        ? AppColors.error
        : AppColors.textBody;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: correctState || incorrectState ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: correctState
                      ? AppColors.success
                      : incorrectState
                      ? AppColors.error
                      : AppColors.neutralSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  letter,
                  style: TextStyle(
                    color: correctState || incorrectState
                        ? AppColors.surface
                        : letterColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ),
              if (correctState)
                const Icon(Icons.check_circle, color: AppColors.success)
              else if (incorrectState)
                const Icon(Icons.cancel, color: AppColors.error),
            ],
          ),
        ),
      ),
    );
  }
}

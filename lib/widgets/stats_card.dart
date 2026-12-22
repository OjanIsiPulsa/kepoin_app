import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_card.dart';

class StatsCard extends StatelessWidget {
  const StatsCard({
    super.key,
    required this.contentsRead,
    required this.categoriesExplored,
    required this.averageQuizScore,
    required this.categoryBreakdown,
  });

  final int contentsRead;
  final int categoriesExplored;
  final int averageQuizScore;
  final Widget categoryBreakdown;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _Statistic(
                  label: 'Materi Dibaca',
                  value: '$contentsRead',
                  valueColor: AppColors.primary,
                ),
              ),
              const _VerticalDivider(),
              Expanded(
                child: _Statistic(
                  label: 'Kategori Dijelajahi',
                  value: '$categoriesExplored dari 8',
                  valueColor: AppColors.textPrimary,
                  valueFontSize: 15,
                ),
              ),
              const _VerticalDivider(),
              Expanded(
                child: _Statistic(
                  label: 'Rata-rata Skor Kuis',
                  value: '$averageQuizScore%',
                  valueColor: AppColors.warningText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 14),
          const Text(
            'Materi per Kategori',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          categoryBreakdown,
        ],
      ),
    );
  }
}

class _Statistic extends StatelessWidget {
  const _Statistic({
    required this.label,
    required this.value,
    required this.valueColor,
    this.valueFontSize = 21,
  });

  final String label;
  final String value;
  final Color valueColor;
  final double valueFontSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: valueColor,
            fontSize: valueFontSize,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 10,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 48,
    margin: const EdgeInsets.symmetric(horizontal: 8),
    color: AppColors.border,
  );
}

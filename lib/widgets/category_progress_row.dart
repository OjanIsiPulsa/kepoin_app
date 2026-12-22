import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CategoryProgressRow extends StatelessWidget {
  const CategoryProgressRow({
    super.key,
    required this.categoryName,
    required this.readCount,
    required this.totalCount,
    required this.color,
  });

  final String categoryName;
  final int readCount;
  final int totalCount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final progress = totalCount == 0 ? 0.0 : readCount / totalCount;
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          SizedBox(
            width: 88,
            child: Text(
              categoryName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textBody,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress.clamp(0, 1),
                minHeight: 8,
                backgroundColor: AppColors.neutralSoft,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 20,
            child: Text(
              '$readCount',
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

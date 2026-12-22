import 'package:flutter/material.dart';

import 'app_colors.dart';

class CategoryStyle {
  const CategoryStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;

  static const Map<String, CategoryStyle> styles = {
    'Sains': CategoryStyle(
      backgroundColor: AppColors.warningSoft,
      foregroundColor: AppColors.textPrimary,
      icon: Icons.science_outlined,
    ),
    'Biologi': CategoryStyle(
      backgroundColor: AppColors.primarySoft,
      foregroundColor: AppColors.textPrimary,
      icon: Icons.biotech_outlined,
    ),
    'Astronomi': CategoryStyle(
      backgroundColor: AppColors.warningSoft,
      foregroundColor: AppColors.textPrimary,
      icon: Icons.public,
    ),
    'Teknologi': CategoryStyle(
      backgroundColor: AppColors.neutralSoft,
      foregroundColor: AppColors.primary,
      icon: Icons.memory,
    ),
    'Sejarah': CategoryStyle(
      backgroundColor: AppColors.neutralSoft,
      foregroundColor: AppColors.primary,
      icon: Icons.account_balance_outlined,
    ),
    'Geografi': CategoryStyle(
      backgroundColor: AppColors.neutralSoft,
      foregroundColor: AppColors.primary,
      icon: Icons.map_outlined,
    ),
    'Psikologi': CategoryStyle(
      backgroundColor: AppColors.neutralSoft,
      foregroundColor: AppColors.primary,
      icon: Icons.psychology_outlined,
    ),
    'Sehari-hari': CategoryStyle(
      backgroundColor: AppColors.neutralSoft,
      foregroundColor: AppColors.primary,
      icon: Icons.local_cafe_outlined,
    ),
  };

  static const CategoryStyle fallback = CategoryStyle(
    backgroundColor: AppColors.neutralSoft,
    foregroundColor: AppColors.primary,
    icon: Icons.category_outlined,
  );

  static CategoryStyle of(String category) => styles[category] ?? fallback;
}

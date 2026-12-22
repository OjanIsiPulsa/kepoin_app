import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

enum AdminSection { dashboard, content, quizzes, categories }

class AdminSubNav extends StatelessWidget {
  const AdminSubNav({
    super.key,
    required this.selectedSection,
    required this.onSelected,
  });

  final AdminSection selectedSection;
  final ValueChanged<AdminSection> onSelected;

  static const _sections = [
    (section: AdminSection.dashboard, label: 'Dashboard'),
    (section: AdminSection.content, label: 'Konten'),
    (section: AdminSection.quizzes, label: 'Kuis'),
    (section: AdminSection.categories, label: 'Kategori'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      alignment: Alignment.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            for (final item in _sections)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _AdminNavItem(
                  label: item.label,
                  selected: selectedSection == item.section,
                  onTap: () => onSelected(item.section),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AdminNavItem extends StatelessWidget {
  const _AdminNavItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primarySoft : AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.primary : AppColors.textBody,
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

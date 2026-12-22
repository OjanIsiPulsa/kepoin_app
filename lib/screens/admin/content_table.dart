import 'package:flutter/material.dart';

import '../../models/knowledge_content.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

class ContentTable extends StatelessWidget {
  const ContentTable({
    super.key,
    required this.contents,
    required this.categoryNames,
    required this.onVerify,
    required this.onEdit,
    required this.onDelete,
  });

  final List<KnowledgeContent> contents;
  final Map<String, String> categoryNames;
  final ValueChanged<KnowledgeContent> onVerify;
  final ValueChanged<KnowledgeContent> onEdit;
  final ValueChanged<KnowledgeContent> onDelete;

  @override
  Widget build(BuildContext context) {
    if (contents.isEmpty) {
      return const Center(
        child: Text(
          'Tidak ada konten yang cocok.',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: contents.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final content = contents[index];
        return _ContentRow(
          content: content,
          categoryName: categoryNames[content.categoryId] ?? 'Lainnya',
          onVerify: () => onVerify(content),
          onEdit: () => onEdit(content),
          onDelete: () => onDelete(content),
        );
      },
    );
  }
}

class _ContentRow extends StatelessWidget {
  const _ContentRow({
    required this.content,
    required this.categoryName,
    required this.onVerify,
    required this.onEdit,
    required this.onDelete,
  });

  final KnowledgeContent content;
  final String categoryName;
  final VoidCallback onVerify;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isVerified = content.status == 'verified';
    return AppCard(
      padding: const EdgeInsets.all(14),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  content.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _StatusBadge(isVerified: isVerified),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            categoryName,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 2,
            runSpacing: 2,
            children: [
              if (!isVerified)
                TextButton.icon(
                  onPressed: onVerify,
                  icon: const Icon(Icons.verified_outlined, size: 17),
                  label: const Text('Verifikasi'),
                  style: _actionStyle(AppColors.primary),
                ),
              TextButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 17),
                label: const Text('Edit'),
                style: _actionStyle(AppColors.textBody),
              ),
              TextButton.icon(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded, size: 17),
                label: const Text('Hapus'),
                style: _actionStyle(AppColors.error),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ButtonStyle _actionStyle(Color color) => TextButton.styleFrom(
    foregroundColor: color,
    visualDensity: VisualDensity.compact,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
  );
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isVerified});

  final bool isVerified;

  @override
  Widget build(BuildContext context) {
    final background = isVerified ? AppColors.success : AppColors.warningSoft;
    final foreground = isVerified ? AppColors.surface : AppColors.warningText;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isVerified ? 'Terverifikasi' : 'Menunggu',
        style: TextStyle(
          color: foreground,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

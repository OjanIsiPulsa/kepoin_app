import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_categories.dart';
import '../models/category.dart';
import '../models/knowledge_content.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/category_chip.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key, required this.onOpenContent});

  final ValueChanged<KnowledgeContent> onOpenContent;

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  bool _isPicking = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
      children: [
        Center(
          child: Container(
            width: 92,
            height: 92,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.casino_outlined,
              color: AppColors.primary,
              size: 42,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Temukan Pengetahuan\nTak Terduga',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Satu ketukan untuk fakta baru yang bikin\nkamu bilang "wah, baru tahu!"',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 22),
        SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: _isPicking ? null : () => _pickContent(),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
            icon: _isPicking
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.surface,
                    ),
                  )
                : const Icon(Icons.casino_outlined),
            label: const Text('Acak Pengetahuan'),
          ),
        ),
        const SizedBox(height: 22),
        AppCard(
          padding: const EdgeInsets.all(16),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Atau pilih langsung dari 8 kategori',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in dummyCategories)
                    CategoryChip(
                      category: category,
                      onTap: () => _pickContent(category: category),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickContent({Category? category}) async {
    if (_isPicking) return;
    setState(() => _isPicking = true);
    try {
      final content = await context.read<AppState>().pickRandomContent(
        categoryId: category?.id,
      );
      if (!mounted) return;
      if (content == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              category == null
                  ? 'Belum ada materi yang dapat dijelajahi.'
                  : 'Belum ada materi ${category.name} yang dapat dijelajahi.',
            ),
          ),
        );
        return;
      }
      widget.onOpenContent(content);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memilih materi: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }
}

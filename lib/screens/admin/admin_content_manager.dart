import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/dummy_categories.dart';
import '../../models/knowledge_content.dart';
import '../../services/app_state.dart';
import '../../theme/app_colors.dart';
import 'content_editor.dart';
import 'content_filter_chip.dart';
import 'content_table.dart';

class AdminContentManager extends StatefulWidget {
  const AdminContentManager({super.key});

  @override
  State<AdminContentManager> createState() => _AdminContentManagerState();
}

class _AdminContentManagerState extends State<AdminContentManager> {
  final _searchController = TextEditingController();
  String _statusFilter = 'all';
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final categoriesById = {
      for (final category in dummyCategories) category.id: category.name,
    };
    final allCount = state.contents.length;
    final draftCount = state.contents
        .where((content) => content.status == 'draft')
        .length;
    final verifiedCount = state.contents
        .where((content) => content.status == 'verified')
        .length;
    final filteredContents = state.contents.where((content) {
      final matchesStatus =
          _statusFilter == 'all' || content.status == _statusFilter;
      final category = categoriesById[content.categoryId] ?? '';
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          query.isEmpty ||
          content.title.toLowerCase().contains(query) ||
          category.toLowerCase().contains(query);
      return matchesStatus && matchesQuery;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Kelola Konten',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: () => _openEditor(context, state),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Tambah'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Cari judul atau kategori...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Hapus pencarian',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ContentFilterChip(
                label: 'Semua ($allCount)',
                selected: _statusFilter == 'all',
                onTap: () => setState(() => _statusFilter = 'all'),
              ),
              ContentFilterChip(
                label: 'Menunggu ($draftCount)',
                selected: _statusFilter == 'draft',
                onTap: () => setState(() => _statusFilter = 'draft'),
              ),
              ContentFilterChip(
                label: 'Terverifikasi ($verifiedCount)',
                selected: _statusFilter == 'verified',
                onTap: () => setState(() => _statusFilter = 'verified'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ContentTable(
            contents: filteredContents,
            categoryNames: categoriesById,
            onVerify: (content) => _verifyContent(state, content),
            onEdit: (content) => _openEditor(context, state, content: content),
            onDelete: (content) => _confirmDelete(state, content),
          ),
        ),
      ],
    );
  }

  Future<void> _openEditor(
    BuildContext context,
    AppState state, {
    KnowledgeContent? content,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: ContentEditor(content: content, onSave: state.saveContent),
      ),
    );
  }

  Future<void> _verifyContent(
    AppState state,
    KnowledgeContent content,
  ) async {
    final uri = Uri.tryParse(content.sourceUrl.trim());
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Masukkan URL sumber HTTPS yang valid sebelum verifikasi.',
          ),
        ),
      );
      return;
    }

    try {
      await state.saveContent(
        KnowledgeContent(
          id: content.id,
          categoryId: content.categoryId,
          title: content.title,
          fact: content.fact,
          explanation: content.explanation,
          image: content.image,
          sourceUrl: content.sourceUrl.trim(),
          status: 'verified',
        ),
      );
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memverifikasi konten: $error')),
        );
      }
    }
  }

  Future<void> _confirmDelete(
    AppState state,
    KnowledgeContent content,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus konten?'),
        content: Text('“${content.title}” akan dihapus dari aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.surface,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await state.deleteContent(content.id);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menghapus konten: $error')),
        );
      }
    }
  }
}

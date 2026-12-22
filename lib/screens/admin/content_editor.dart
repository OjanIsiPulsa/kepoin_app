import 'package:flutter/material.dart';

import '../../data/dummy_categories.dart';
import '../../models/knowledge_content.dart';
import '../../theme/app_colors.dart';
import '../../widgets/primary_button.dart';

class ContentEditor extends StatefulWidget {
  const ContentEditor({
    super.key,
    required this.content,
    required this.onSave,
  });

  final KnowledgeContent? content;
  final Future<void> Function(KnowledgeContent content) onSave;

  @override
  State<ContentEditor> createState() => _ContentEditorState();
}

class _ContentEditorState extends State<ContentEditor> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _factController;
  late final TextEditingController _explanationController;
  late final TextEditingController _sourceController;
  late String _categoryId;
  bool _isSaving = false;

  bool get _isEditing => widget.content != null;

  @override
  void initState() {
    super.initState();
    final content = widget.content;
    _titleController = TextEditingController(text: content?.title ?? '');
    _factController = TextEditingController(text: content?.fact ?? '');
    _explanationController = TextEditingController(
      text: content?.explanation ?? '',
    );
    _sourceController = TextEditingController(text: content?.sourceUrl ?? '');
    _categoryId = content?.categoryId ?? dummyCategories.first.id;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _factController.dispose();
    _explanationController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _isEditing ? 'Editor Konten' : 'Tambah Konten',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _ModeBadge(isEditing: _isEditing),
              ],
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _titleController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _factController,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Fakta Singkat',
                border: OutlineInputBorder(),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _explanationController,
              textCapitalization: TextCapitalization.sentences,
              minLines: 3,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Penjelasan',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _categoryId,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final category in dummyCategories)
                  DropdownMenuItem(
                    value: category.id,
                    child: Text(category.name),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _categoryId = value);
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sourceController,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'Sumber (URL)',
                hintText: 'https://...',
                border: OutlineInputBorder(),
              ),
              validator: _sourceValidator,
            ),
            const SizedBox(height: 18),
            PrimaryButton(
              label: _isSaving ? 'Menyimpan...' : 'Simpan Konten',
              onPressed: _isSaving ? null : _save,
            ),
          ],
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) =>
      value == null || value.trim().isEmpty ? 'Bagian ini wajib diisi.' : null;

  String? _sourceValidator(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      return 'Masukkan URL HTTPS yang valid.';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.content;
    final content = KnowledgeContent(
      id: existing?.id ?? 'k_admin_${DateTime.now().microsecondsSinceEpoch}',
      categoryId: _categoryId,
      title: _titleController.text.trim(),
      fact: _factController.text.trim(),
      explanation: _explanationController.text.trim(),
      image: existing?.image ?? '',
      sourceUrl: _sourceController.text.trim(),
      status: existing?.status ?? 'draft',
    );
    setState(() => _isSaving = true);
    try {
      await widget.onSave(content);
      if (mounted) Navigator.of(context).pop();
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan konten: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

class _ModeBadge extends StatelessWidget {
  const _ModeBadge({required this.isEditing});

  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isEditing ? 'Mode Edit' : 'Mode Tambah',
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

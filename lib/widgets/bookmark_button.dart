import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.isBookmarked,
    required this.onPressed,
  });

  final bool isBookmarked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: isBookmarked ? 'Hapus dari koleksi' : 'Simpan ke koleksi',
      onPressed: onPressed,
      visualDensity: VisualDensity.compact,
      icon: Icon(
        isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        color: isBookmarked ? AppColors.primary : AppColors.textMuted,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/category_style.dart';

class Illustration extends StatelessWidget {
  const Illustration({
    super.key,
    required this.imagePath,
    required this.category,
    this.height = 180,
    this.borderRadius = 16,
  });

  final String imagePath;
  final String category;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(category);
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded) return child;
          return AnimatedOpacity(
            opacity: frame == null ? 0 : 1,
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOut,
            child: child,
          );
        },
        errorBuilder: (context, error, stackTrace) => SizedBox(
          height: height,
          child: ColoredBox(
            color: style.backgroundColor,
            child: Center(
              child: Icon(
                style.icon,
                size: 56,
                color: AppColors.primary.withValues(alpha: 0.75),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class KepoinAppBar extends StatelessWidget implements PreferredSizeWidget {
  const KepoinAppBar({super.key, this.onAvatarTap});

  final VoidCallback? onAvatarTap;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 60,
      titleSpacing: 20,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.surface,
              size: 20,
            ),
          ),
          const SizedBox(width: 9),
          const Text(
            'KEPOIN',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        Semantics(
          button: true,
          label: 'Buka profil',
          child: InkWell(
            onTap: onAvatarTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.3),
                ),
                color: AppColors.primarySoft,
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: AppColors.primary,
                size: 21,
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
  }
}

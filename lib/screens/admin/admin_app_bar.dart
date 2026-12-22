import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class AdminAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AdminAppBar({super.key, required this.onReturn});

  final VoidCallback onReturn;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 60,
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      leading: PopupMenuButton<String>(
        tooltip: 'Menu admin',
        icon: const Icon(Icons.menu_rounded),
        onSelected: (value) {
          if (value == 'return') onReturn();
        },
        itemBuilder: (context) => const [
          PopupMenuItem(
            value: 'return',
            child: Text('Kembali ke Aplikasi'),
          ),
        ],
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              size: 19,
              color: AppColors.surface,
            ),
          ),
          const SizedBox(width: 8),
          const Flexible(
            child: Text(
              'KEPOIN Admin',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.primarySoft,
            child: Icon(
              Icons.person_outline_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import 'admin_app_bar.dart';
import 'admin_content_manager.dart';
import 'admin_sub_nav.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  AdminSection _section = AdminSection.content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AdminAppBar(
        onReturn: () => Navigator.of(context, rootNavigator: true).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            AdminSubNav(
              selectedSection: _section,
              onSelected: (section) => setState(() => _section = section),
            ),
            Expanded(
              child: _section == AdminSection.content
                  ? const AdminContentManager()
                  : const Center(
                      child: AppCard(
                        child: Text(
                          'Segera hadir',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

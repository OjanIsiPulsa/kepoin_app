import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/app_state.dart';
import 'services/randomization_service.dart';
import 'services/storage_service.dart';
import 'screens/main_shell.dart';
import 'theme/app_theme.dart';

class KepoinApp extends StatelessWidget {
  const KepoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(
        storage: StorageService(),
        randomizationService: RandomizationService(random: Random()),
      ),
      child: MaterialApp(
        title: 'KEPOIN',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}

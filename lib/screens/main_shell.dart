import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/knowledge_content.dart';
import '../services/app_state.dart';
import '../widgets/kepoin_app_bar.dart';
import '../widgets/kepoin_bottom_nav.dart';
import 'admin/admin_screen.dart';
import 'collection_screen.dart';
import 'deep_dive_screen.dart';
import 'discovery_screen.dart';
import 'home_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _homeNavigatorKey = GlobalKey<NavigatorState>();
  int _currentIndex = 0;
  bool _homeCanPop = false;
  late final Future<void> _initialization;
  late final _HomeNavigatorObserver _homeNavigatorObserver;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initialization,
      builder: (context, snapshot) {
        return PopScope(
          canPop: _currentIndex == 0 && !_homeCanPop,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            if (_homeCanPop) {
              _homeNavigatorKey.currentState?.pop();
            } else if (_currentIndex != 0) {
              setState(() => _currentIndex = 0);
            }
          },
          child: Scaffold(
            appBar: KepoinAppBar(onAvatarTap: _openAdmin),
            body: _buildBody(snapshot),
            bottomNavigationBar: KepoinBottomNav(
              currentIndex: _currentIndex,
              onTap: _selectTab,
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _homeNavigatorObserver = _HomeNavigatorObserver(_updateHomeCanPop);
    _initialization = context.read<AppState>().initialize();
  }

  Widget _buildBody(AsyncSnapshot<void> snapshot) {
    if (snapshot.hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Gagal memuat materi: ${snapshot.error}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: CircularProgressIndicator());
    }

    return IndexedStack(
      index: _currentIndex,
      children: [
        Navigator(
          key: _homeNavigatorKey,
          observers: [_homeNavigatorObserver],
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => const HomeScreen(),
          ),
        ),
        DiscoveryScreen(onOpenContent: _openContent),
        CollectionScreen(onOpenContent: _openContent),
      ],
    );
  }

  void _selectTab(int index) {
    if (index == 0 && _currentIndex == 0 && _homeCanPop) {
      _homeNavigatorKey.currentState?.popUntil((route) => route.isFirst);
    }
    setState(() => _currentIndex = index);
  }

  void _openContent(KnowledgeContent content) {
    final navigator = _homeNavigatorKey.currentState;
    navigator?.popUntil((route) => route.isFirst);
    navigator?.push(
      MaterialPageRoute<void>(
        builder: (_) => DeepDiveScreen(content: content),
      ),
    );
    setState(() => _currentIndex = 0);
  }

  void _openAdmin() {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(builder: (_) => const AdminScreen()),
    );
  }

  void _updateHomeCanPop() {
    final canPop = _homeNavigatorKey.currentState?.canPop() ?? false;
    if (canPop == _homeCanPop) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && canPop != _homeCanPop) {
        setState(() => _homeCanPop = canPop);
      }
    });
  }
}

class _HomeNavigatorObserver extends NavigatorObserver {
  _HomeNavigatorObserver(this.onChange);

  final VoidCallback onChange;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChange();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChange();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChange();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    onChange();
  }
}


import 'package:flutter/material.dart';

import '../explore/pages/explore_root_page.dart';
import '../home/pages/home_root_page.dart';
import '../messages/pages/messages_root_page.dart';
import '../profile/pages/profile_root_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  final _navigatorKeys = List.generate(4, (_) => GlobalKey<NavigatorState>());

  @override
  Widget build(BuildContext context) {
    final tabs = <_TabItem>[
      const _TabItem(
        label: '首页',
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
        root: HomeRootPage(),
      ),
      const _TabItem(
        label: '发现',
        icon: Icons.explore_outlined,
        selectedIcon: Icons.explore,
        root: ExploreRootPage(),
      ),
      const _TabItem(
        label: '消息',
        icon: Icons.forum_outlined,
        selectedIcon: Icons.forum,
        root: MessagesRootPage(),
      ),
      const _TabItem(
        label: '我的',
        icon: Icons.person_outline,
        selectedIcon: Icons.person,
        root: ProfileRootPage(),
      ),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final navigator = _navigatorKeys[_currentIndex].currentState;
        if (navigator != null && navigator.canPop()) {
          navigator.pop();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: List.generate(
            tabs.length,
            (index) => _TabNavigator(
              navigatorKey: _navigatorKeys[index],
              child: tabs[index].root,
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            if (index == _currentIndex) {
              _navigatorKeys[index].currentState?.popUntil(
                (route) => route.isFirst,
              );
              return;
            }
            setState(() => _currentIndex = index);
          },
          destinations: tabs
              .map(
                (tab) => NavigationDestination(
                  icon: Icon(tab.icon),
                  selectedIcon: Icon(tab.selectedIcon),
                  label: tab.label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _TabNavigator extends StatelessWidget {
  const _TabNavigator({required this.navigatorKey, required this.child});

  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (_) {
        return MaterialPageRoute<void>(builder: (_) => child);
      },
    );
  }
}

class _TabItem {
  const _TabItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.root,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget root;
}

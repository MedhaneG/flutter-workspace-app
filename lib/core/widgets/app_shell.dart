import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  int _getIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/tasks')) return 0;
    if (location.startsWith('/notes')) return 1;
    if (location.startsWith('/board')) return 2;
    if (location.startsWith('/calendar')) return 3;
    if (location.startsWith('/settings')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _getIndex(context),
            onDestinationSelected: (index) {
              final routes = ['/tasks', '/notes', '/board', '/calendar', '/settings'];
              context.go(routes[index]);
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.task_alt), label: Text('Tasks')),
              NavigationRailDestination(icon: Icon(Icons.note), label: Text('Notes')),
              NavigationRailDestination(icon: Icon(Icons.view_kanban), label: Text('Board')),
              NavigationRailDestination(icon: Icon(Icons.calendar_month), label: Text('Calendar')),
              NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}


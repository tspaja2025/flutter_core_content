import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const Dashboard()),
    GoRoute(
      path: '/contentLibrary',
      builder: (context, state) => const ContentLibrary(),
    ),
    GoRoute(path: '/media', builder: (context, state) => const Media()),
    GoRoute(path: '/analytics', builder: (context, state) => const Analytics()),
    GoRoute(path: '/users', builder: (context, state) => const Users()),
    GoRoute(path: '/settings', builder: (context, state) => const Settings()),
  ],
);

void main() {
  runApp(const FlutterCoreContent());
}

class FlutterCoreContent extends StatelessWidget {
  const FlutterCoreContent({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Core Content',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: router,
    );
  }
}

class AppScaffold extends StatefulWidget {
  final int currentIndex;
  final Widget child;

  const AppScaffold({
    super.key,
    required this.currentIndex,
    required this.child,
  });

  @override
  State<AppScaffold> createState() => _AppScaffold();
}

class _AppScaffold extends State<AppScaffold> {
  void _onDestinationSelected(int index) {
    if (index == widget.currentIndex) return;

    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/contentLibrary');
        break;
      case 2:
        context.go('/media');
        break;
      case 3:
        context.go('/analytics');
        break;
      case 4:
        context.go('/users');
        break;
      case 5:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: UnconstrainedBox(
          child: Image.asset(
            'images/corecontent_logo.png',
            width: 48,
            height: 48,
          ),
        ),
        title: const Text('CoreContent'),
        actions: [
          SizedBox(
            width: 270,
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Symbols.search),
                hintText: 'Search records, assets or users',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Symbols.notifications)),
          const CircleAvatar(
            backgroundImage: AssetImage(
              'images/professional_studio_headshot_of_a_diverse_woman_in_her_early_30s_creative.png',
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NavigationRail(
              selectedIndex: widget.currentIndex,
              groupAlignment: -1.0,
              onDestinationSelected: _onDestinationSelected,
              labelType: NavigationRailLabelType.all,
              destinations: [
                NavigationRailDestination(
                  icon: const Icon(Symbols.dashboard),
                  selectedIcon: const Icon(Symbols.dashboard, fill: 1),
                  label: const Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Symbols.text_ad),
                  selectedIcon: const Icon(Symbols.text_ad, fill: 1),
                  label: const Text('Content Library'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Symbols.image),
                  selectedIcon: const Icon(Symbols.image, fill: 1),
                  label: const Text('Media'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Symbols.analytics),
                  selectedIcon: const Icon(Symbols.analytics, fill: 1),
                  label: const Text('Analytics'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Symbols.people),
                  selectedIcon: const Icon(Symbols.people, fill: 1),
                  label: const Text('Users'),
                ),
                NavigationRailDestination(
                  icon: const Icon(Symbols.settings),
                  selectedIcon: const Icon(Symbols.settings, fill: 1),
                  label: const Text('Settings'),
                ),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
            widget.child,
          ],
        ),
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 0,
      child: Expanded(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Posts'),
                                const Icon(Symbols.text_ad),
                              ],
                            ),
                            Row(
                              children: [
                                const Text('1,492'),
                                const Icon(Symbols.trending_up),
                                const Text('12%'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Site Traffic (m)'),
                                const Icon(Symbols.trending_up),
                              ],
                            ),
                            Row(
                              children: [
                                const Text('284K'),
                                const Icon(Symbols.trending_up),
                                const Text('5.4%'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Pending Reviews'),
                                const Icon(Symbols.edit_square),
                              ],
                            ),
                            Row(
                              children: [
                                const Text('18'),
                                const Icon(Symbols.trending_up),
                                const Text('3 new'),
                              ],
                            ),
                            LinearProgressIndicator(value: 0.80, minHeight: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Storage used'),
                                const Icon(Symbols.cloud),
                              ],
                            ),
                            Row(
                              children: [
                                const Text('42.8 GB'),
                                const Text('/ 50 GB'),
                              ],
                            ),
                            LinearProgressIndicator(value: 0.43, minHeight: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.withValues(alpha: 0.3),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Recent Activity'),
                                TextButton(
                                  onPressed: () {},
                                  child: const Text('View All'),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    width: 44,
                                    height: 44,
                                    child: const Icon(Symbols.edit),
                                  ),
                                  title: const Text(
                                    'Sarah Jenkins updated the Home Page Hero Section.',
                                  ),
                                  subtitle: const Text('2 hours ago'),
                                ),
                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    width: 44,
                                    height: 44,
                                    child: const Icon(Symbols.comment),
                                  ),
                                  title: const Text(
                                    'New comment from Alex Chen on Designing for Scale.',
                                  ),
                                  subtitle: const Text('4 hours ago'),
                                ),
                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    width: 44,
                                    height: 44,
                                    child: const Icon(Symbols.publish),
                                  ),
                                  title: const Text(
                                    'System automatically published Q3 Financial Report.',
                                  ),
                                  subtitle: const Text('Yesterday at 14:00'),
                                ),
                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    width: 44,
                                    height: 44,
                                    child: const Icon(Symbols.warning),
                                  ),
                                  title: const Text(
                                    'Failed to sync Image Asset #482 to CDN.',
                                  ),
                                  subtitle: const Text('Yesterday at 11:23'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text('Quick Draft'),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Post Title',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'What\'s on your mind?',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            FilledButton(
                              onPressed: () {},
                              child: const Text('Save Draft'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.3),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          const Text('Top Performing Content'),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Symbols.filter_list),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Symbols.more_vert),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: DataTable(
                        columns: const [
                          DataColumn(
                            label: Expanded(child: Text('Content Title')),
                          ),
                          DataColumn(label: Expanded(child: Text('Views'))),
                          DataColumn(label: Expanded(child: Text('Comments'))),
                          DataColumn(label: Expanded(child: Text('Status'))),
                        ],
                        rows: const [
                          DataRow(
                            cells: [
                              DataCell(
                                Text('The Future of Enterprise Architecture'),
                              ),
                              DataCell(Text('124,592')),
                              DataCell(Text('342')),
                              DataCell(Text('Published')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(
                                Text('Optimizing Database Queries for Speed'),
                              ),
                              DataCell(Text('89,104')),
                              DataCell(Text('156')),
                              DataCell(Text('Published')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('2024 Product Roadmap')),
                              DataCell(Text('45,210')),
                              DataCell(Text('12')),
                              DataCell(Text('Draft')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('Remote Work Strategies')),
                              DataCell(Text('32,881')),
                              DataCell(Text('89')),
                              DataCell(Text('Needs review')),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContentLibrary extends StatelessWidget {
  const ContentLibrary({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 1,
      child: const Center(child: Text('Content Library')),
    );
  }
}

class Media extends StatelessWidget {
  const Media({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 2,
      child: const Center(child: Text('Media')),
    );
  }
}

class Analytics extends StatelessWidget {
  const Analytics({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 3,
      child: const Center(child: Text('Analytics')),
    );
  }
}

class Users extends StatelessWidget {
  const Users({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 4,
      child: const Center(child: Text('Users')),
    );
  }
}

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentIndex: 5,
      child: const Center(child: Text('Settings')),
    );
  }
}

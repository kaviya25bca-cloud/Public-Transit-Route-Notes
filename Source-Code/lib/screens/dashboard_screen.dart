import 'package:material_ui/material_ui.dart';

import '../models/transit_route.dart';
import '../services/route_repository.dart';
import 'route_detail_screen.dart';
import 'route_editor_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final RouteRepository _repository = RouteRepository();
  late Future<List<TransitRoute>> _routesFuture =
      _repository.loadRoutes();
  final TextEditingController _searchController = TextEditingController();
  List<TransitRoute> _routes = const [];
  bool _favoritesOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TransitRoute> get _filteredRoutes {
    final query = _searchController.text.toLowerCase().trim();
    return _routes.where((route) {
      final matchesFavorite = !_favoritesOnly || route.isFavorite;
      final matchesQuery = query.isEmpty ||
          route.name.toLowerCase().contains(query) ||
          route.lineCode.toLowerCase().contains(query) ||
          route.origin.toLowerCase().contains(query) ||
          route.destination.toLower().contains(query);
      return matchesFavorite && matchesQuery;
    }).toList();
  }

  Future<void> _openEditor() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => RouteEditorScreen(repository: _repository)),
    );
    if (saved == true) {
      setState(() {
        _routesFuture = _repository.loadRoutes();
      });
    }
  }

  Future<void> _openDetail(TransitRoute route) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteDetailScreen(
          route: route,
          repository: _repository,
        ),
      ),
    );
    setState(() {
      _routesFuture = _repository.loadRoutes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text('Route Notes', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('Public Transit', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [colors.primary, colors.primaryContainer]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('YOUR COMMUTE, ORGANIZED', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                const Text('Save routes, stops, and transfer notes', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _openEditor,
                  style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: colors.primary),
                  icon: const Icon(Icons.add),
                  label: const Text('Add route'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search routes or stops',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: colors.surfaceContainerLow,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('All routes')),
              ButtonSegment(value: true, label: Text('Favorites')),
            ],
            selected: {_favoritesOnly},
            onSelectionChanged: (selection) =>
                setState(() => _favoritesOnly = selection.first),
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<TransitRoute>>(
            future: _routesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Text('Could not load saved routes');
              }
              _routes = snapshot.data ?? const [];
              final filtered = _filteredRoutes;
              if (filtered.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No matching routes')),
                  ),
                );
              }
              return Column(
                children: [
                  for (final route in filtered)
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        onTap: () => _openDetail(route),
                        leading: CircleAvatar(
                          backgroundColor: Color(route.colorHex),
                          foregroundColor: Colors.white,
                          child: Text(
                            route.lineCode,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        title: Text(route.name),
                        subtitle:
                            Text('${route.origin} to ${route.destination}'),
                        trailing: route.isFavorite
                            ? const Icon(Icons.favorite,
                                color: Colors.redAccent)
                            : const Icon(Icons.chevron_right),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

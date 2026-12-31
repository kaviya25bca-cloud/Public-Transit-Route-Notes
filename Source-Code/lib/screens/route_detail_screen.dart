import 'package:material_ui/material_ui.dart';

import '../models/transit_route.dart';
import '../services/route_repository.dart';
import 'route_editor_screen.dart';

class RouteDetailScreen extends StatefulWidget {
  const RouteDetailScreen({
    super.key,
    required this.route,
    required this.repository,
  });

  final TransitRoute route;
  final RouteRepository repository;

  @override
  State<RouteDetailScreen> createState() => _RouteDetailScreenState();
}

class _RouteDetailScreenState extends State<RouteDetailScreen> {
  late TransitRoute _route = widget.route;

  Future<void> _toggleFavorite() async {
    _route = _route.copyWith(isFavorite: !_route.isFavorite);
    final routes = await widget.repository.loadRoutes();
    final index = routes.indexWhere((item) => item.id == _route.id);
    if (index >= 0) routes[index] = _route;
    await widget.repository.saveRoutes(routes);
    if (mounted) setState(() {});
  }

  Future<void> _delete() async {
    final routes = await widget.repository.loadRoutes();
    routes.removeWhere((item) => item.id == _route.id);
    await widget.repository.saveRoutes(routes);
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteEditorScreen(
          repository: widget.repository,
          route: _route,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(_route.name),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _route.isFavorite ? Icons.favorite : Icons.favorite_border,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') _edit();
              if (value == 'delete') _delete();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(_route.colorHex),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_route.lineCode}  ${_route.origin} -> ${_route.destination}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Stops', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final stop in _route.stops)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Text('${stop.sequence}'),
                ),
                title: Text(stop.name),
                subtitle: Text(
                  [
                    stop.area,
                    stop.transferInfo,
                    stop.arrivalNote,
                  ].where((text) => text.isNotEmpty).join(' • '),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text('Notes', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                _route.notes.isEmpty ? 'No personal notes yet.' : _route.notes,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

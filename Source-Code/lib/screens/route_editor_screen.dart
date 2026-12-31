import 'package:material_ui/material_ui.dart';

import '../models/transit_route.dart';
import '../models/transit_stop.dart';
import '../services/route_repository.dart';

class RouteEditorScreen extends StatefulWidget {
  const RouteEditorScreen({
    super.key,
    required this.repository,
    this.route,
  });

  final RouteRepository repository;
  final TransitRoute? route;

  @override
  State<RouteEditorScreen> createState() => _RouteEditorScreenState();
}

class _RouteEditorScreenState extends State<RouteEditorScreen> {
  final _name = TextEditingController();
  final _lineCode = TextEditingController();
  final _origin = TextEditingController();
  final _destination = TextEditingController();
  final _mode = TextEditingController(text: 'Metro');
  final _notes = TextEditingController();

  @override
  void initState() {
    super.initState();
    final route = widget.route;
    if (route != null) {
      _name.text = route.name;
      _lineCode.text = route.lineCode;
      _origin.text = route.origin;
      _destination.text = route.destination;
      _mode.text = route.mode;
      _notes.text = route.notes;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _lineCode.dispose();
    _origin.dispose();
    _destination.dispose();
    _mode.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty ||
        _origin.text.trim().isEmpty ||
        _destination.text.trim().isEmpty) {
      return;
    }
    final existing = widget.route;
    final now = DateTime.now();
    final route = TransitRoute(
      id: existing?.id ??
          'route-${now.microsecondsSinceEpoch}',
      name: _name.text.trim(),
      lineCode: _lineCode.text.trim(),
      mode: _mode.text.trim(),
      origin: _origin.text.trim(),
      destination: _destination.text.trim(),
      colorHex: existing?.colorHex ?? 0xFF1D5D88,
      isFavorite: existing?.isFavorite ?? false,
      notes: _notes.text.trim(),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
      stops: existing?.stops ??
          [
            TransitStop(
              id: 'stop-origin-${now.microsecondsSinceEpoch}',
              name: _origin.text.trim(),
              area: '',
              sequence: 1,
              transferInfo: '',
              arrivalNote: '',
            ),
            TransitStop(
              id: 'stop-destination-${now.microsecondsSinceEpoch}',
              name: _destination.text.trim(),
              area: '',
              sequence: 2,
              transferInfo: '',
              arrivalNote: '',
            ),
          ],
    );
    final routes = await widget.repository.loadRoutes();
    final index =
        routes.indexWhere((item) => item.id == route.id);
    if (index >= 0) {
      routes[index] = route;
    } else {
      routes.add(route);
    }
    await widget.repository.saveRoutes(routes);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.route == null ? 'Add route' : 'Edit route'),
        actions: [
          TextButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Route name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _lineCode,
            decoration: const InputDecoration(labelText: 'Line code'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _origin,
            decoration: const InputDecoration(labelText: 'Origin'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _destination,
            decoration: const InputDecoration(labelText: 'Destination'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _mode,
            decoration: const InputDecoration(labelText: 'Mode'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Personal notes'),
          ),
        ],
      ),
    );
  }
}

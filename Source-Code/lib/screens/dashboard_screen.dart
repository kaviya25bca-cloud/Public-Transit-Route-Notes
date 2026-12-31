import 'package:material_ui/material_ui.dart';

import '../models/transit_route.dart';
import '../services/route_repository.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final RouteRepository _repository = RouteRepository();
  late final Future<List<TransitRoute>> _routesFuture =
      _repository.loadRoutes();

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
                  onPressed: () {},
                  style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: colors.primary),
                  icon: const Icon(Icons.add),
                  label: const Text('Add route'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FutureBuilder<List<TransitRoute>>(
            future: _routesFuture,
            builder: (context, snapshot) {
              final count = snapshot.data?.length ?? 0;
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    child: const Icon(Icons.route),
                  ),
                  title: Text('$count saved routes'),
                  subtitle: Text(
                    snapshot.hasData
                        ? 'Available offline on this device'
                        : 'Loading saved routes',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

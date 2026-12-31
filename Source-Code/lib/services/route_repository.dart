import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transit_route.dart';
import '../models/transit_stop.dart';

class RouteRepository {
  RouteRepository({this._preferences});

  static const _routesKey = 'public_transit_route_notes.routes';

  SharedPreferences? _preferences;

  Future<SharedPreferences> get _store async =>
      _preferences ??= await SharedPreferences.getInstance();

  Future<List<TransitRoute>> loadRoutes() async {
    final store = await _store;
    final encoded = store.getString(_routesKey);
    if (encoded == null || encoded.isEmpty) {
      final seedRoutes = sampleRoutes();
      await saveRoutes(seedRoutes);
      return seedRoutes;
    }

    final decoded = jsonDecode(encoded) as List<dynamic>;
    return decoded
        .map((item) => TransitRoute.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveRoutes(List<TransitRoute> routes) async {
    final encoded =
        jsonEncode(routes.map((route) => route.toJson()).toList());
    final store = await _store;
    await store.setString(_routesKey, encoded);
  }

  static List<TransitRoute> sampleRoutes() {
    final now = DateTime(2026, 12, 31, 10);
    return [
      TransitRoute(
        id: 'route-blue-line',
        name: 'Blue Line commute',
        lineCode: 'BL',
        mode: 'Metro',
        origin: 'Central',
        destination: 'Harbor',
        colorHex: 0xFF1D5D88,
        isFavorite: true,
        notes: 'Leave at least 8 minutes for the platform transfer.',
        createdAt: now,
        updatedAt: now,
        stops: const [
          TransitStop(
            id: 'stop-central',
            name: 'Central',
            area: 'Downtown',
            sequence: 1,
            transferInfo: 'Connect to City Loop',
            arrivalNote: 'Use the east exit',
          ),
          TransitStop(
            id: 'stop-river',
            name: 'River Park',
            area: 'Riverside',
            sequence: 2,
            transferInfo: 'No transfer',
            arrivalNote: 'Front door',
          ),
          TransitStop(
            id: 'stop-harbor',
            name: 'Harbor',
            area: 'Waterfront',
            sequence: 3,
            transferInfo: 'Bus 22 at the south exit',
            arrivalNote: 'Final stop',
          ),
        ],
      ),
      TransitRoute(
        id: 'route-bus-22',
        name: 'Bus 22 express',
        lineCode: '22',
        mode: 'Bus',
        origin: 'Market',
        destination: 'University',
        colorHex: 0xFFE87935,
        isFavorite: false,
        notes: 'Rush-hour bus may skip the library stop.',
        createdAt: now,
        updatedAt: now,
        stops: const [
          TransitStop(
            id: 'stop-market',
            name: 'Market',
            area: 'Central',
            sequence: 1,
            transferInfo: 'Metro C at the station',
            arrivalNote: 'Northbound lane',
          ),
          TransitStop(
            id: 'stop-library',
            name: 'Library',
            area: 'Midtown',
            sequence: 2,
            transferInfo: 'Walk to Metro A',
            arrivalNote: 'Request stop',
          ),
          TransitStop(
            id: 'stop-university',
            name: 'University',
            area: 'Campus',
            sequence: 3,
            transferInfo: 'Campus shuttle',
            arrivalNote: 'Main gate',
          ),
        ],
      ),
    ];
  }
}

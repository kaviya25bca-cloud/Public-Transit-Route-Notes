import 'package:flutter_test/flutter_test.dart';
import 'package:public_transit_route_notes/models/transit_route.dart';
import 'package:public_transit_route_notes/models/transit_stop.dart';
import 'package:public_transit_route_notes/services/route_repository.dart';

void main() {
  test('seed routes include route metadata and ordered stops', () {
    final routes = RouteRepository.sampleRoutes();

    expect(routes, hasLength(2));
    expect(routes.first.isFavorite, isTrue);
    expect(routes.first.stops.first.sequence, 1);
    expect(routes.last.stops.last.name, 'University');
  });

  test('route and stop JSON round trip preserves data', () {
    final route = RouteRepository.sampleRoutes().first;
    final decoded = TransitRoute.fromJson(route.toJson());

    expect(decoded.name, route.name);
    expect(decoded.stops, hasLength(route.stops.length));
    expect(decoded.stops.first.transferInfo, isA<String>());
  });

  test('stop copyWith updates an arrival note', () {
    const stop = TransitStop(
      id: 'stop-1',
      name: 'Central',
      area: 'Downtown',
      sequence: 1,
      transferInfo: 'Metro',
      arrivalNote: 'East exit',
    );

    expect(stop.copyWith(arrivalNote: 'West exit').arrivalNote, 'West exit');
  });
}

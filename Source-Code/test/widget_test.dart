import 'package:flutter_test/flutter_test.dart';

import 'package:public_transit_route_notes/app.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const PublicTransitRouteNotesApp());
    expect(find.text('Route Notes'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}

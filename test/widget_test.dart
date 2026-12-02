import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:divano/screens/dashboard_screen.dart';
import 'package:divano/screens/inventory_screen.dart';
import 'package:divano/screens/login_screen.dart';

Widget _wrap(Widget child) => MaterialApp(home: child);

void main() {
  testWidgets('Login blocks empty submit and shows errors', (tester) async {
    await tester.pumpWidget(_wrap(const LoginScreen()));

    await tester.tap(find.byType(InkResponse).last);
    await tester.pump();

    expect(find.text('Please enter your username'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.byType(DashboardScreen), findsNothing);
  });

  testWidgets('Login with credentials opens the dashboard', (tester) async {
    await tester.pumpWidget(_wrap(const LoginScreen()));

    await tester.enterText(find.byType(TextFormField).first, 'user');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.tap(find.byType(InkResponse).last);
    await tester.pumpAndSettle();

    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('Inventory sort by quantity puts highest stock first', (
    tester,
  ) async {
    // Tall screen so all three lazily-built cards are on screen.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_wrap(const InventoryScreen()));

    double top(String name) => tester.getTopLeft(find.text(name)).dy;
    // Default (Name): Caroline Desk is first alphabetically.
    expect(top('Caroline Desk'), lessThan(top('Headphone Stand')));

    await tester.tap(find.text('Name'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quantity').last);
    await tester.pumpAndSettle();

    // 401 (Caroline) > 301 (Wacky) > 201 (Headphone)
    expect(top('Caroline Desk'), lessThan(top('Wacky Chair')));
    expect(top('Wacky Chair'), lessThan(top('Headphone Stand')));
  });
}

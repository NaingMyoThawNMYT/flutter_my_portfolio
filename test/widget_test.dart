import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('renders single-page minimalist portfolio without bottom bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PortfolioApp());

    expect(find.text('Naing Myo Thaw'), findsOneWidget);
    expect(find.text('Senior Flutter & Mobile Engineer'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('1Cube'), findsOneWidget);
    expect(find.text('School Canteen mPOS'), findsOneWidget);
  });

  testWidgets('toggles between white and black monochrome themes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PortfolioApp());

    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/trips/presentation/cards/flight_form.dart';

void main() {
  testWidgets('FlightFormPage renders single flight form by default', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ProviderScope(
          child: FlightFormPage(tripId: 'test-trip-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Add Flight'), findsOneWidget);
    expect(find.text('Auto-fill with AI Scan'), findsOneWidget);
    expect(find.text('🛫 Outbound'), findsOneWidget);
    expect(find.text('🛬 Return'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Save Flight'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Save Flight'), findsOneWidget);
  });

  testWidgets('FlightFormPage can toggle to dual flight mode and show both sections', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ProviderScope(
          child: FlightFormPage(tripId: 'test-trip-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tap the add return flight button to enter dual mode
    await tester.tap(find.byIcon(Icons.add_road));
    await tester.pumpAndSettle();

    expect(find.text('Add Round-Trip Flights'), findsOneWidget);
    expect(find.text('🛫 Flight 1: Departure (Outbound)'), findsOneWidget);
    expect(find.text('2 Flight Cards will be created in your trip'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('🛬 Flight 2: Return (Inbound)'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('🛬 Flight 2: Return (Inbound)'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Save Both Flights to Trip (2 Cards)'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Save Both Flights to Trip (2 Cards)'), findsOneWidget);
  });
}

// Basic smoke test for the OfferCompare starter home screen.
//
// The counter stands in for "offers added to the comparison".

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:offer_compare/main.dart';

void main() {
  testWidgets('Home renders branding and the offer counter increments', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const OfferCompareApp());

    // The app bar shows the OfferCompare wordmark exactly once.
    expect(find.text('OfferCompare'), findsOneWidget);

    // Verify that the counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();

    // Verify that the counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('lays out without overflow on a 390x844 phone screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const OfferCompareApp());
    await tester.pumpAndSettle();

    // Any RenderFlex overflow or layout error would be captured here.
    expect(tester.takeException(), isNull);
    expect(find.text('OfferCompare'), findsOneWidget);

    // The FAB remains tappable at phone width.
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}

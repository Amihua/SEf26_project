import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../tool/wolfguard_m3_walkthrough.dart';

void main() {
  testWidgets('M3 walkthrough reaches an evidence-safe catalog candidate', (
    tester,
  ) async {
    await tester.pumpWidget(const M3WalkthroughBootstrap());
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) => widget is Banner && widget.message == 'SYNTHETIC CATALOG',
      ),
      findsOneWidget,
    );
    expect(find.text('Delisted whole milk'), findsOneWidget);
    expect(find.text('Blocked 1'), findsOneWidget);

    await tester.tap(find.text('Review with WolfGuard'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preview safe repair'));
    await tester.pumpAndSettle();

    expect(find.text('Evidence-safe alternatives'), findsOneWidget);
    expect(find.text('Listed whole milk'), findsOneWidget);
    expect(find.textContaining('package size not verified'), findsOneWidget);
    expect(find.text('Use in repair preview'), findsOneWidget);
  });
}

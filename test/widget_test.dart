import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:task1/main.dart';

void main() {
  testWidgets('Bid starts at \$100 and rises by \$50 per tap', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MaximumBid()));

    expect(find.text('\$100'), findsOneWidget);

    await tester.tap(find.text('Increase Bid by \$50'));
    await tester.pump();
    expect(find.text('\$150'), findsOneWidget);

    await tester.tap(find.text('Increase Bid by \$50'));
    await tester.pump();
    expect(find.text('\$200'), findsOneWidget);
  });
}

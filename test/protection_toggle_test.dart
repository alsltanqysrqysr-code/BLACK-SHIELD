import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:black_shield/main.dart';

void main() {
  testWidgets('protection switch changes only the demo state', (tester) async {
    await tester.pumpWidget(const BlackShieldApp());

    final toggle = find.byType(Switch);
    expect(toggle, findsOneWidget);
    await tester.tap(toggle);
    await tester.pump();

    expect(find.text('تم تفعيل وضع العرض التجريبي'), findsOneWidget);
  });
}

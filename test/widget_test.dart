import 'package:flutter_test/flutter_test.dart';
import 'package:black_shield/main.dart';

void main() {
  testWidgets('dashboard starts with protection clearly disabled', (tester) async {
    await tester.pumpWidget(const BlackShieldApp());

    expect(find.text('BLACK SHIELD'), findsOneWidget);
    expect(find.text('حالة الحماية'), findsOneWidget);
    expect(find.text('لم يتم تفعيل الحماية الفعلية بعد'), findsOneWidget);
  });
}

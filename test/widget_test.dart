import 'package:flutter_test/flutter_test.dart';
import 'package:taleemi/main.dart';

void main() {
  testWidgets('Taleemi home screen renders learning subjects', (tester) async {
    await tester.pumpWidget(const TaleemiApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('أهلاً'), findsOneWidget);
    expect(find.text('اللغة العربية'), findsWidgets);
    expect(find.text('الرياضيات'), findsWidgets);
  });
}

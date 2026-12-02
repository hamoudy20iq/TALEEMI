import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taleemi/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Taleemi home screen renders learning subjects', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TaleemiApp());

    // The home screen contains a continuously repeating mascot animation,
    // so pump a bounded frame instead of waiting for all animations to settle.
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();

    expect(find.textContaining('أهلاً'), findsOneWidget);
    expect(find.text('اللغة العربية'), findsWidgets);
    expect(find.text('الرياضيات'), findsWidgets);
  });
}

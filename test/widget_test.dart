import 'dart:ui' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taleemi/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Taleemi home and subjects screens render', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TaleemiApp());
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();

    expect(find.textContaining('أهلاً'), findsOneWidget);
    expect(find.text('المواد'), findsOneWidget);

    await tester.tap(find.text('المواد'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();

    expect(find.text('المواد الدراسية'), findsOneWidget);
    expect(find.text('اللغة العربية'), findsOneWidget);
    expect(find.text('الرياضيات'), findsOneWidget);
  });
}

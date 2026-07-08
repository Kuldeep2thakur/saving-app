// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:safelock_app/main.dart';

void main() {
  testWidgets('SafeLock app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SafeLockApp());
    expect(find.byType(SafeLockApp), findsOneWidget);
  });
}

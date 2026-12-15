import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:toy_flutter/test_prc/integration_counter_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('end-to-end test', () {
    testWidgets('FAB를 누르면 카운터가 1 증가한다', (tester) async {
      await tester.pumpWidget(const IntegrationCounterApp());

      expect(find.text('0'), findsOneWidget);

      final fab = find.byKey(const ValueKey('increment'));
      await tester.tap(fab);
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 2)); // 화면 확인용 (연습할 때만)

      expect(find.text('1'), findsOneWidget);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toy_flutter/test_prc/integration_counter_app.dart';

void main() {
	testWidgets('FAB를 누르면 카운터가 1 증가해야 한다', (tester) async { 
		await tester.pumpWidget(const IntegrationCounterApp());
		// 3단계: Key로 위젯 찾기
    	final counterFinder = find.byKey(const Key('counter'));
    	final buttonFinder = find.byKey(const Key('increment'));

		// 4단계: 처음 값이 0인지 확인
		expect(tester.widget<Text>(counterFinder).data, '0');

		// 5단계: 버튼 탭 → 다시 그리기 → 1인지 확인
		await tester.tap(buttonFinder);
		await tester.pump();

		expect(tester.widget<Text>(counterFinder).data, '1');
	});

}

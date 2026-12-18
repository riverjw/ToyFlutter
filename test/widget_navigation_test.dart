import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toy_flutter/test_prc/navigation_screen.dart';

void main() {
  // 예제 1 ~ 3의 testWidgets를   testWidgets('사과를 누르면 상세화면으로 이동.',(tester) async {

    /*
    testWidgets('사과를 누르면 상세화면으로 이동',(tester) async { 
      await tester.pumpWidget(const MaterialApp(home : FruitListScreen()));
      expect(find.text('과일 목록'),findsOneWidget);
      await tester.tap(find.text('사과'));
      await tester.pumpAndSettle();

      expect(find.text('사과 상세'), findsOneWidget);
      expect(find.text('사과를 선택했습니다'), findsOneWidget);
      expect(find.text('과일 목록'), findsNothing);
    });
    */

  testWidgets('목록으로 버튼을 누르면 목록 화면으로 돌아와야 한다', (tester) async {
    // 1. 목록 화면 그리기
      await tester.pumpWidget(const MaterialApp(home: FruitListScreen()));
    // 2. 바나나 누르기
      await tester.tap(find.text('바나나'));
    // 3. 애니메이션이 끝날 때까지 그리기
      await tester.pumpAndSettle();
    // 4. '바나나 상세'가 보이는지 확인
      expect(find.text('바나나 상세'), findsOneWidget);
    // 5. '목록으로' 버튼 누르기
      await tester.tap(find.text('목록으로'));
    // 6. 애니메이션이 끝날 때까지 그리기
      await tester.pumpAndSettle();
    // 7. '과일 목록'이 보이는지 확인
      expect(find.text('바나나 상세'),findsOneWidget);
    // 8. '바나나 상세'가 없는지 확인
  });

  testWidgets('AppBar의 뒤로가기를 누르면 목록 화면으로 돌아와야 한다', (tester) async {
    // 1. 목록 화면 그리기

    // 2. 포도 누르기

    // 3. 애니메이션이 끝날 때까지 그리기

    // 4. AppBar 왼쪽의 ← 버튼 누르기 (힌트: tester에 전용 함수가 있음)

    // 5. 애니메이션이 끝날 때까지 그리기

    // 6. '과일 목록'이 보이는지 확인
  });
}
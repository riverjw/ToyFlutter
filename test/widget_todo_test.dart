import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toy_flutter/test_prc/todo_screen.dart';


void main() {
  // 문제 1 ~ 4의 testWidgets를 여기에 작성
  testWidgets('사과를 누르면 상세화면으로 이동.',(tester) async {
    await tester.pumpWidget(const MaterialApp(home : FruitListScreen()));
    expect(find text('과일 목록'),findsOneWideget);
    await tester.tap(find.text('사과'));
    await tester.pumpAndSettle();
  });
}

/*
void main() {
  // 문제 1 ~ 4의 testWidgets를 여기에 작성
  testWidgets('처음에는 0개가 보여야 한다.',(tester) async {
  await tester.pumpWidget(const MaterialApp(home: TodoScreen()));
  expect(find.text('0개'),findsOneWidget);
  });
}
*/
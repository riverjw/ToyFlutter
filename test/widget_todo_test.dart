import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toy_flutter/test_prc/todo_screen.dart';


void main() {
  // 문제 1 ~ 4의 testWidgets를 여기에 작성
  testWidgets('처음에는 0개가 보여야 한다.',(tester) async {
    await tester.pumpWidget(const MaterialApp(home: TodoScreen()));
    await tester.enterText(find.byType(TextField),'우유');

    await tester.tap(find.text('추가'));
    await tester.pump();

    expect(find.text('우유'),findsOneWidget);
    expect(find.text('1개'), findsOneWidget);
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
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:toy_flutter/test_prc/navigation_screen.dart';

// Patrol 첫 테스트: widget_navigation_test.dart 와 같은 동작을 Patrol 문법으로
//
// 실행 (에뮬레이터 켜고): patrol test -t patrol_test/navigation_test.dart

void main() {
  patrolTest('사과를 누르면 상세 화면으로 이동해야 한다', ($) async {
    // 화면 그리기 + 애니메이션 끝날 때까지 기다리기
    await $.pumpWidgetAndSettle(const MaterialApp(home: FruitListScreen()));

    // $('글자') = find.text('글자')
    // tap() 이 화면에 나타날 때까지 기다렸다가 누르고, 애니메이션까지 기다림
    await $('사과').tap();

    expect($('사과 상세'), findsOneWidget);
    expect($('사과를 선택했습니다'), findsOneWidget);
  });

  patrolTest('목록으로 버튼을 누르면 목록 화면으로 돌아와야 한다', ($) async {
    await $.pumpWidgetAndSettle(const MaterialApp(home: FruitListScreen()));

    await $('바나나').tap();
    expect($('바나나 상세'), findsOneWidget);

    await $('목록으로').tap();
    expect($('과일 목록'), findsOneWidget);
    expect($('바나나 상세'), findsNothing);
  });
}

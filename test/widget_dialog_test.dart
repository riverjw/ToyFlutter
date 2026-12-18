import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toy_flutter/test_prc/dialog_screen.dart';

void main() {
  testWidgets('휴지통을 누르면 삭제 확인 다이얼로그가 떠야 한다', (tester) async {
    // 1. 장보기 목록 화면 그리기

    // 2. 처음에는 다이얼로그(AlertDialog)가 없는지 확인

    // 3. 우유의 휴지통 누르기 (Key 사용)

    // 4. 다이얼로그가 열리는 애니메이션이 끝날 때까지 그리기

    // 5. 다이얼로그(AlertDialog)가 1개 있는지 확인

    // 6. '우유을(를) 삭제할까요?' 글자가 보이는지 확인
  });

  testWidgets('취소를 누르면 다이얼로그가 닫히고 항목은 남아야 한다', (tester) async {
    // 1. 장보기 목록 화면 그리기

    // 2. 우유의 휴지통 누르기

    // 3. 애니메이션이 끝날 때까지 그리기

    // 4. '취소' 누르기

    // 5. 애니메이션이 끝날 때까지 그리기

    // 6. 다이얼로그가 없는지 확인

    // 7. '우유'가 아직 있는지 확인
  });

  testWidgets('삭제를 누르면 다이얼로그가 닫히고 항목이 사라져야 한다', (tester) async {
    // 1. 장보기 목록 화면 그리기

    // 2. 빵의 휴지통 누르기

    // 3. 애니메이션이 끝날 때까지 그리기

    // 4. '삭제' 누르기

    // 5. 애니메이션이 끝날 때까지 그리기

    // 6. 다이얼로그가 없는지 확인

    // 7. '빵'이 없는지 확인

    // 8. 목록 항목(ListTile)이 2개 남았는지 확인
  });
}

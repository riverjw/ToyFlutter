import 'package:flutter/material.dart';

// 위젯 테스트 연습 3: 화면 이동, pumpAndSettle
//
// 단독 실행: flutter run -t lib/test_prc/navigation_screen.dart

void main() {
  runApp(const MaterialApp(home: FruitListScreen()));
}

// 첫 화면: 과일 목록
class FruitListScreen extends StatelessWidget {
  const FruitListScreen({super.key});

  static const fruits = ['사과', '바나나', '포도'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('과일 목록')),
      body: ListView(
        children: [
          for (final fruit in fruits)
            ListTile(
              title: Text(fruit),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FruitDetailScreen(name: fruit),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

// 두 번째 화면: 과일 상세
class FruitDetailScreen extends StatelessWidget {
  final String name;

  const FruitDetailScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$name 상세')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$name를 선택했습니다'),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('목록으로'),
            ),
          ],
        ),
      ),
    );
  }
}

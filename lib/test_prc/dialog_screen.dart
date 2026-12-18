import 'package:flutter/material.dart';

// 위젯 테스트 연습 4: 다이얼로그 열기, 닫기
//
// 단독 실행: flutter run -d chrome -t lib/test_prc/dialog_screen.dart

void main() {
  runApp(const MaterialApp(home: ShoppingListScreen()));
}

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final List<String> _items = ['우유', '빵', '계란'];

  Future<void> _confirmDelete(String item) async {
    // 다이얼로그를 띄우고, 사용자가 누른 버튼 결과(true/false)를 기다림
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('삭제 확인'),
        content: Text('$item을(를) 삭제할까요?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );

    if (ok == true) {
      setState(() {
        _items.remove(item);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('장보기 목록')),
      body: ListView(
        children: [
          for (final item in _items)
            ListTile(
              title: Text(item),
              trailing: IconButton(
                // 휴지통이 여러 개라서 항목마다 다른 Key를 붙임
                key: Key('delete_$item'),
                icon: const Icon(Icons.delete),
                onPressed: () => _confirmDelete(item),
              ),
            ),
        ],
      ),
    );
  }
}

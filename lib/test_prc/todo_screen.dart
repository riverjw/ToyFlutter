import 'package:flutter/material.dart';

// 위젯 테스트 연습 2: 글자 입력, 위젯 나타남/사라짐 확인
//
// 단독 실행: flutter run -t lib/test_prc/todo_screen.dart

void main() {
  runApp(const MaterialApp(home: TodoScreen()));
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _controller = TextEditingController();
  final List<String> _todos = [];
  String? _error;

  void _addTodo() {
    final text = _controller.text.trim();
    setState(() {
      if (text.isEmpty) {
        _error = '할 일을 입력하세요';
        return;
      }
      _error = null;
      _todos.add(text);
      _controller.clear();
    });
  }

  void _removeTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('할 일')),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(errorText: _error),
                ),
              ),
              ElevatedButton(
                onPressed: _addTodo,
                child: const Text('추가'),
              ),
            ],
          ),
          Text('${_todos.length}개'),
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_todos[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _removeTodo(index),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

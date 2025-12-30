import 'package:flutter/material.dart';
import '../model/todo.dart';

class CompletedTodoPage extends StatelessWidget {
  final List<Todo> todos;

  const CompletedTodoPage({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    final completed = todos.where((t) => t.isDone).toList();

    return completed.isEmpty
        ? const Center(child: Text('Belum ada todo selesai'))
        : ListView.builder(
            itemCount: completed.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(Icons.check, color: Colors.green),
                title: Text(completed[index].title),
              );
            },
          );
  }
}

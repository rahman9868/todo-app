import 'package:flutter/material.dart';
import '../model/todo.dart';
import 'add_todo_page.dart';
import 'edit_todo_page.dart';

class TodoListPage extends StatefulWidget {
  final List<Todo> todos;

  const TodoListPage({super.key, required this.todos});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTodoPage()),
          );
          if (result != null) {
            widget.todos.add(result);
            refresh();
          }
        },
      ),
      body: widget.todos.isEmpty
          ? const Center(child: Text('Belum ada todo'))
          : ListView.builder(
              itemCount: widget.todos.length,
              itemBuilder: (context, index) {
                final todo = widget.todos[index];

                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isDone,
                      onChanged: (val) {
                        todo.isDone = val ?? false;
                        todo.updatedAt = DateTime.now();
                        refresh();
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: todo.description != null
                        ? Text(todo.description!)
                        : null,
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditTodoPage(todo: todo),
                        ),
                      );
                      if (result != null) refresh();
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        widget.todos.removeAt(index);
                        refresh();
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}

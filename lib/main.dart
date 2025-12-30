import 'package:flutter/material.dart';
import 'model/todo.dart';
import 'todo_list_page.dart';
import 'completed_todo_page.dart';
import 'settings_page.dart';
import 'widgets/app_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedMenu = 'todo';
  final List<Todo> todos = [];

  void onMenuTap(String menu) {
    setState(() => selectedMenu = menu);
    Navigator.pop(context);
  }

  Widget getBody() {
    switch (selectedMenu) {
      case 'completed':
        return CompletedTodoPage(todos: todos);
      case 'settings':
        return const SettingsPage();
      default:
        return TodoListPage(todos: todos);
    }
  }

  String getTitle() {
    switch (selectedMenu) {
      case 'completed':
        return 'Completed Todo';
      case 'settings':
        return 'Settings';
      default:
        return 'Todo List';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(getTitle())),
      drawer: AppDrawer(onMenuTap: onMenuTap),
      body: getBody(),
    );
  }
}

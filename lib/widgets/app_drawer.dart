import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final Function(String) onMenuTap;

  const AppDrawer({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('Todo App'),
            accountEmail: Text('user.flutter@app'),
            currentAccountPicture: CircleAvatar(
              child: Icon(Icons.check_circle),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Todo List'),
            onTap: () => onMenuTap('todo'),
          ),
          ListTile(
            leading: const Icon(Icons.done),
            title: const Text('Completed'),
            onTap: () => onMenuTap('completed'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () => onMenuTap('settings'),
          ),
        ],
      ),
    );
  }
}

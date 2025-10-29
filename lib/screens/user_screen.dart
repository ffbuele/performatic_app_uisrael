import 'package:flutter/material.dart';
import 'package:performatic_app/database/user_dao.dart';
import 'package:performatic_app/models/user_model.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final controller = TextEditingController();
  final userDao = UserDao();
  List<UserModel> users = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    final data = await userDao.readAll();
    setState(() => users = data);
  }

  Future<void> _addUser() async {
    if (controller.text.isEmpty) return;
    final user = UserModel(name: controller.text);
    final id = await userDao.insert(user);
    controller.clear();
    setState(() => users.add(user.copyWith(id: id)));
  }

  Future<void> _deleteUser(UserModel user) async {
    await userDao.delete(user);
    setState(() => users.removeWhere((u) => u.id == user.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Usuarios')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Nombre del usuario',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addUser,
                  child: const Text("Agregar"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    leading: Text('${user.id}'),
                    title: Text(user.name),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteUser(user),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

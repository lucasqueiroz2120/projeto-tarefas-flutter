import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../about/about_screen.dart';
import '../auth/login_screen.dart';
import '../tasks/completed_tasks_screen.dart';
import '../tasks/task_create_screen.dart';
import '../tasks/task_filter_screen.dart';
import '../tasks/task_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().loggedUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Tela Principal')),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(user?.name ?? 'Usuário'),
              accountEmail: Text(user?.email ?? ''),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt_outlined),
              title: const Text('Listar tarefas'),
              onTap: () {
                Navigator.pop(context);
                _openPage(context, const TaskListScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_task),
              title: const Text('Cadastrar tarefa'),
              onTap: () {
                Navigator.pop(context);
                _openPage(context, const TaskCreateScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.filter_alt_outlined),
              title: const Text('Filtrar tarefas'),
              onTap: () {
                Navigator.pop(context);
                _openPage(context, const TaskFilterScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: const Text('Tarefas concluídas'),
              onTap: () {
                Navigator.pop(context);
                _openPage(context, const CompletedTasksScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Sobre'),
              onTap: () {
                Navigator.pop(context);
                _openPage(context, const AboutScreen());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair'),
              onTap: () {
                context.read<AuthProvider>().logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _HomeButton(
              icon: Icons.list_alt_outlined,
              label: 'Listar\nTarefas',
              onTap: () => _openPage(context, const TaskListScreen()),
            ),
            _HomeButton(
              icon: Icons.add_task,
              label: 'Nova\nTarefa',
              onTap: () => _openPage(context, const TaskCreateScreen()),
            ),
            _HomeButton(
              icon: Icons.check_circle_outline,
              label: 'Concluídas',
              onTap: () => _openPage(context, const CompletedTasksScreen()),
            ),
            _HomeButton(
              icon: Icons.filter_alt_outlined,
              label: 'Filtrar\nTarefas',
              onTap: () => _openPage(context, const TaskFilterScreen()),
            ),
            _HomeButton(
              icon: Icons.info_outline,
              label: 'Sobre',
              onTap: () => _openPage(context, const AboutScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HomeButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 42),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

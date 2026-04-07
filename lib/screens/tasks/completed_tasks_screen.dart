import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/task_provider.dart';

class CompletedTasksScreen extends StatelessWidget {
  const CompletedTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final completedTasks = context.watch<TaskProvider>().completedTasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Tarefas Concluídas')),
      body: completedTasks.isEmpty
          ? const Center(child: Text('Nenhuma tarefa concluída até o momento.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: completedTasks.length,
              itemBuilder: (context, index) {
                final task = completedTasks[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: Text(task.title),
                    subtitle: Text('${task.description}\nPrioridade: ${task.priority}'),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}

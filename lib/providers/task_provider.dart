import 'package:flutter/material.dart';

import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [
    TaskModel(
      title: 'Estudar Flutter',
      description: 'Revisar navegação, formulários e provider.',
      priority: 'Alta',
    ),
    TaskModel(
      title: 'Montar apresentação',
      description: 'Preparar slides e vídeo curto do projeto.',
      priority: 'Média',
    ),
    TaskModel(
      title: 'Subir no GitHub',
      description: 'Criar repositório público e enviar o código.',
      priority: 'Baixa',
      isDone: true,
    ),
  ];

  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  List<TaskModel> get completedTasks =>
      _tasks.where((task) => task.isDone).toList();

  void addTask(TaskModel task) {
    _tasks.add(task);
    notifyListeners();
  }

  void editTask(int index, TaskModel updatedTask) {
    _tasks[index] = updatedTask;
    notifyListeners();
  }

  void toggleTaskStatus(int index) {
    _tasks[index].isDone = !_tasks[index].isDone;
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  List<TaskModel> filterByPriority(String priority) {
    if (priority == 'Todas') {
      return List.unmodifiable(_tasks);
    }
    return _tasks.where((task) => task.priority == priority).toList();
  }
}

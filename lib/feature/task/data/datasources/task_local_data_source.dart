import 'package:firebase_flutter/feature/task/data/model/task_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract interface class TaskLocalDataSource {
  Future<void> uploadLocalTasks({required List<TaskModel> tasks});

  List<TaskModel> loadTasks();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Box box;

  TaskLocalDataSourceImpl(this.box);

  @override
  List<TaskModel> loadTasks() {
    List<TaskModel> tasks = [];

    for (int i = 0; i < box.length; i++) {
      final taskData = box.getAt(i);
      if (taskData != null) {
        final key = box.keyAt(i);
        tasks.add(
          TaskModel.fromJson(
            Map<String, dynamic>.from(taskData),
            key.toString(),
          ),
        );
      }
    }

    return tasks;
  }

  @override
  Future<void> uploadLocalTasks({required List<TaskModel> tasks}) async {
    await box.clear();
    await box.putAll(
      Map.fromEntries(tasks.map((task) => MapEntry(task.id, task.toJson()))),
    );
  }
}

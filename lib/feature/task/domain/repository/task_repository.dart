import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/feature/task/domain/entities/task.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class TaskRepository {
  Future<Either<Failure, TaskEnity>> uploadTask({
    required String title,
    required String description,
    required String color,
    required DateTime date,
  });
  Future<Either<Failure, List<TaskEnity>>> getAllTasks();
}

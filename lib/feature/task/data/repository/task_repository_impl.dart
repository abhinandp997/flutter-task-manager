import 'package:firebase_flutter/core/error/exceptions.dart';
import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/network/connection_checker.dart';
import 'package:firebase_flutter/feature/task/data/datasources/task_local_data_source.dart';
import 'package:firebase_flutter/feature/task/data/datasources/task_remote_data_source.dart';
import 'package:firebase_flutter/feature/task/domain/entities/task.dart';
import 'package:firebase_flutter/feature/task/domain/repository/task_repository.dart';
import 'package:fpdart/fpdart.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource taskLocalDataSource;
  final TaskRemoteDataSource taskRemoteDataSource;
  final ConnectionChecker connectionChecker;

  TaskRepositoryImpl(
    this.taskLocalDataSource,
    this.taskRemoteDataSource,
    this.connectionChecker,
  );

  @override
  Future<Either<Failure, List<TaskEnity>>> getAllTasks() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final tasks = taskLocalDataSource.loadTasks();
        return right(tasks);
      }

      final tasks = await taskRemoteDataSource.getAllTasks();
      taskLocalDataSource.uploadLocalTasks(tasks: tasks);
      return right(tasks);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, TaskEnity>> uploadTask({
    required String title,
    required String description,
    required String color,
    required DateTime date,
  }) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No internet Connection!'));
      }

      final task = await taskRemoteDataSource.uploadTasks(
        title: title,
        description: description,
        color: color,
        date: date,
      );

      return right(task);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}

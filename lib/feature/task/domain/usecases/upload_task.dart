import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:firebase_flutter/feature/task/domain/entities/task.dart';
import 'package:firebase_flutter/feature/task/domain/repository/task_repository.dart';
import 'package:fpdart/fpdart.dart';

class UploadTask implements Usecase<TaskEnity, UploadParams> {
  final TaskRepository taskRepository;

  UploadTask(this.taskRepository);

  @override
  Future<Either<Failure, TaskEnity>> call(params) async {
    return await taskRepository.uploadTask(
      title: params.title,
      description: params.description,
      color: params.color,
      date: params.date,
    );
  }
}

class UploadParams {
  final String title;
  final String description;
  final String color;
  final DateTime date;

  UploadParams(this.title, this.description, this.color, this.date);
}

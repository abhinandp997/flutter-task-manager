import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:firebase_flutter/feature/task/domain/entities/task.dart';
import 'package:firebase_flutter/feature/task/domain/repository/task_repository.dart';
import 'package:fpdart/fpdart.dart';


class GetAllTasks implements Usecase<List<TaskEnity>, NoParams> {

  final TaskRepository taskRepository;

  GetAllTasks(this.taskRepository);

  @override
  Future<Either<Failure, List<TaskEnity>>> call(NoParams params) async {
   return await taskRepository.getAllTasks();
  }
  
}
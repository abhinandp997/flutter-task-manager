part of 'task_bloc.dart';

@immutable
sealed class TaskState {}

final class TaskInitial extends TaskState {}

final class TaskLoading extends TaskState {}

final class TaskFailure extends TaskState {
  final String error;

  TaskFailure(this.error);
}

final class TaskUploadSuccess extends TaskState {
  final TaskEnity task;

  TaskUploadSuccess(this.task);
}

final class TaskDisplaySuccess extends TaskState {
  final List<TaskEnity> tasks;

  TaskDisplaySuccess(this.tasks);
}

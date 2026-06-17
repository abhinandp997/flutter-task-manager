part of 'task_bloc.dart';

@immutable
sealed class TaskEvent {}

final class TaskUpload extends TaskEvent {
  final String title;
  final String description;
  final String color;
  final DateTime date;

  TaskUpload(this.title, this.description, this.color, this.date);
}

final class TaskGetAllTasks extends TaskEvent {}

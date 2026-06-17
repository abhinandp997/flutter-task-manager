// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:firebase_flutter/feature/task/domain/entities/task.dart';
import 'package:firebase_flutter/feature/task/domain/usecases/get_all_tasks.dart';
import 'package:firebase_flutter/feature/task/domain/usecases/upload_task.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final UploadTask _uploadTask;
  final GetAllTasks _getAllTasks;

  TaskBloc({required UploadTask uploadTask, required GetAllTasks getAllTasks})
    : _uploadTask = uploadTask,
      _getAllTasks = getAllTasks,
      super(TaskInitial()) {
    on<TaskUpload>(_onTaskUpload);
    on<TaskGetAllTasks>(_onTaskGetAllTasks);
  }

  void _onTaskUpload(TaskUpload event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    print("Inside _onTaskUpload");
    final res = await _uploadTask(
      UploadParams(event.title, event.description, event.color, event.date),
    );

    res.fold(
      (l) => emit(TaskFailure(l.message)),
      (task) => emit(TaskUploadSuccess(task)),
    );
  }

  void _onTaskGetAllTasks(
    TaskGetAllTasks event,
    Emitter<TaskState> emit,
  ) async {
    print("Inside _onTaskGetAllTasks");
    emit(TaskLoading());

    final res = await _getAllTasks(NoParams());
    res.fold(
      (failure) => emit(TaskFailure(failure.message)),
      (tasks) => emit(TaskDisplaySuccess(tasks)),
    );
  }
}

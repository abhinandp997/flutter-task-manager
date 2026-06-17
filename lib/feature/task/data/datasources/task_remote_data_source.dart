import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/core/error/exceptions.dart';
import 'package:firebase_flutter/feature/task/data/model/task_model.dart';
import 'package:uuid/uuid.dart';

abstract interface class TaskRemoteDataSource {
  Future<TaskModel> uploadTasks({
    required String title,
    required String description,
    required String color,
    required DateTime date,
  });
  Future<List<TaskModel>> getAllTasks();
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  @override
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final currentUserId = FirebaseAuth.instance.currentUser!.uid;

      final snapshot = await FirebaseFirestore.instance
          .collection("tasks")
          .where('creator', isEqualTo: currentUserId)
          // .orderBy('postedAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList();
    } on FirebaseException catch (e) {
      print("get All Task Error ${e.toString()}");
      throw ServerException(e.toString());
    }
  }

  @override
  Future<TaskModel> uploadTasks({
    required String title,
    required String description,
    required String color,
    required DateTime date,
  }) async {
    try {
      final id = const Uuid().v4();

      TaskModel taskModel = TaskModel(
        id: id,
        creatorId: FirebaseAuth.instance.currentUser!.uid,
        title: title,
        description: description,
        postedAt: DateTime.now(),
        date: date,
        color: color,
      );

      await FirebaseFirestore.instance
          .collection('tasks')
          .doc(id)
          .set(taskModel.toJson());

      return taskModel;
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Task uplod Failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

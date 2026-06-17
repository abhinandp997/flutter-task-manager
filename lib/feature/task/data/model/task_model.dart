import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_flutter/feature/task/domain/entities/task.dart';

class TaskModel extends TaskEnity {
  TaskModel({
    required super.id,
    required super.creatorId,
    required super.title,
    required super.description,
    required super.postedAt,
    required super.date,
    required super.color,
  });

  Map<String, dynamic> toJson() {
    return {
      'creatorId': creatorId,
      'title': title,
      'description': description,
      'postedAt': Timestamp.fromDate(postedAt),
      'date': Timestamp.fromDate(date),
      'color': color,
    };
  }

    factory TaskModel.fromJson(Map<String, dynamic> json, String documentId) {
    return TaskModel(
      id: documentId,
      creatorId: json['creatorId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      postedAt: (json['postedAt'] as Timestamp).toDate(),
      date: (json['date'] as Timestamp).toDate(),
      color: json['color'] ?? '',
    );
  }

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return TaskModel(
      id: doc.id,
      creatorId: data['creatorId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      postedAt: (data['postedAt'] as Timestamp).toDate(),
      date: (data['date'] as Timestamp).toDate(),
      color: data['color'] ?? '',
    );
  }

  TaskModel copyWith({
    String? id,
    String? creatorId,
    String? title,
    String? description,
    DateTime? postedAt,
    DateTime? date,
    String? color,
  }) {
    return TaskModel(
      id: id ?? this.id,
      creatorId: creatorId ?? this.creatorId,
      title: title ?? this.title,
      description: description ?? this.description,
      postedAt: postedAt ?? this.postedAt,
      date: date ?? this.date,
      color: color ?? this.color,
    );
  }
}

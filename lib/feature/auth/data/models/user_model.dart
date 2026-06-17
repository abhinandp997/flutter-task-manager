import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;

class UserModel extends User {
  UserModel({required super.id, required super.name, required super.email});

  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
    );
  }

  UserModel copyWith({String? id, String? email, String? name}) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }

  factory UserModel.fromFirebaseUser(firebase.User user) {
    return UserModel(id: user.uid, name: user.displayName ?? '', email: user.email ?? '');
  }
}

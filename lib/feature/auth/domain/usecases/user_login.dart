import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:firebase_flutter/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserLogin implements Usecase<User, UserLoginParams> {
  final AuthRepository authRepository;

  UserLogin(this.authRepository);
  @override
  Future<Either<Failure, User>> call(params) async {
    return await authRepository.loginWithEmailPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class UserLoginParams {
  final String email;
  final String password;

  UserLoginParams({required this.email, required this.password});
}

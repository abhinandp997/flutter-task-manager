import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:firebase_flutter/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';


class SignInWithGoogle implements Usecase<User, NoParams> {
  final AuthRepository authRepository;

  SignInWithGoogle(this.authRepository);
  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await authRepository.signInWithGoogle();
  }
  
}
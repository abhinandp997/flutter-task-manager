import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:firebase_flutter/core/error/exceptions.dart';
import 'package:firebase_flutter/core/error/failure.dart';
import 'package:firebase_flutter/core/network/connection_checker.dart';
import 'package:firebase_flutter/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_flutter/feature/auth/data/models/user_model.dart';
import 'package:firebase_flutter/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final ConnectionChecker connectionChecker;

  AuthRepositoryImpl(this.authRemoteDataSource, this.connectionChecker);

  @override
  Future<Either<Failure, User>> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No internet connection'));
      }

      final user = await authRemoteDataSource.logInWithEmailPassword(
        email: email,
        password: password,
      );
      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No internet connection'));
      }

      final user = await authRemoteDataSource.signUpWithEmailPassword(
        name: name,
        password: password,
        email: email,
      );
      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> signInWithGoogle() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No internet connection'));
      }

      final user = await authRemoteDataSource.sigInWithGoogle();
      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {

      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No internet connection'));
      }
      await authRemoteDataSource.signOut();
      return right(null);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> currentUser() async {
    try {
      if (!await connectionChecker.isConnected) {
        final user = authRemoteDataSource.currentSession;
        if (user == null) return left(Failure("User is not Logged In!"));

        return right(UserModel(id: user.uid, email: user.email!, name: user.displayName!));
      }

      final user = await authRemoteDataSource.getCurrentUserData();
      return right(user!);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}

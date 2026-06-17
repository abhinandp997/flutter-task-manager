import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/core/error/exceptions.dart';
import 'package:firebase_flutter/feature/auth/data/models/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract interface class AuthRemoteDataSource {
  User? get currentSession;

  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String password,
    required String email,
  });

  Future<UserModel> logInWithEmailPassword({
    required String email,
    required String password,
  });

  Future<UserModel> sigInWithGoogle();

  Future<void> signOut();

  Future<UserModel?> getCurrentUserData();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  AuthRemoteDataSourceImpl({
    required FirebaseAuth auth,
    required GoogleSignIn googleSignIn,
  }) : _auth = auth,
       _googleSignIn = googleSignIn;

  @override
  Future<UserModel> logInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final res = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (res.user == null) {
        throw ServerException("User is Null");
      }

      return UserModel.fromFirebaseUser(res.user!);
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String password,
    required String email,
  }) async {
    try {
      final res = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (res.user == null) {
        throw ServerException("User is Null");
      }

      await res.user!.updateDisplayName(name);
      await res.user!.reload();

      final updatedUser = _auth.currentUser;

      if (updatedUser == null) {
        throw ServerException('User is null after reload');
      }

      await _auth.signOut();

      return UserModel.fromFirebaseUser(updatedUser);
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? 'Authentication Failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> sigInWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      if (userCredential.user == null) {
        throw ServerException('Google Sign In failed — user is null');
      }

      return UserModel.fromFirebaseUser(userCredential.user!);
    } on GoogleSignInException catch (e) {
      throw ServerException(e.toString());
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? 'Firebase Auth Failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? 'Firebase Auth Failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  User? get currentSession => _auth.currentUser;

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      await user.reload();
      final refreshedUser = _auth.currentUser;
      if (refreshedUser == null) return null;

      return UserModel.fromFirebaseUser(refreshedUser);

    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? 'Failed to get user');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

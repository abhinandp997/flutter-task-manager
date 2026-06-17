import 'package:firebase_flutter/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:firebase_flutter/core/usecase/usecase.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/current_user.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/sign_in_with_google.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/sign_out.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/user_login.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/user_sign_up.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserLogin _userLogin;
  final SignInWithGoogle _signInWithGoogle;
  final SignOut _signOut;
  final CurrentUser _currentUser;
  final AppUserCubit _appUserCubit;

  AuthBloc({
    required UserSignUp userSignUp,
    required UserLogin userLogin,
    required SignInWithGoogle signInWithGoogle,
    required SignOut signOut,
    required CurrentUser currentUser,
    required AppUserCubit appUserCubit,
  }) : _userSignUp = userSignUp,
       _userLogin = userLogin,
       _signInWithGoogle = signInWithGoogle,
       _signOut = signOut,
       _currentUser = currentUser,
       _appUserCubit = appUserCubit,
       super(AuthInitial()) {
    on<AuthEvent>((_, emit) => AuthLoading());
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthLogin>(_onAuthLogin);
    on<AuthGoogleSigIn>(_onAuthGoogleSigIn);
    on<AuthSignOut>(_onAuthSignOut);
    on<AuthIsUserLoggedIn>(_isUserLoggedIn);
  }

  void _onAuthSignUp(AuthSignUp event, Emitter<AuthState> emit) async {
    try {
      final res = await _userSignUp(
        UserSignUpParams(
          name: event.name,
          email: event.email,
          password: event.password,
        ),
      );
      res.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (user) => _emitAuthSuccess(user, emit),
      );
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void _onAuthLogin(AuthLogin event, Emitter<AuthState> emit) async {
    try {
      print("inside _onAuthLogin");
      final res = await _userLogin(
        UserLoginParams(email: event.email, password: event.password),
      );
      res.fold((failure) => emit(AuthFailure(failure.message)), (user) {
        print("inside _onAuthLogin user ${user.name}");
        _emitAuthSuccess(user, emit);
      });
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void _onAuthGoogleSigIn(
    AuthGoogleSigIn event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final res = await _signInWithGoogle(NoParams());

      res.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (user) => _emitAuthSuccess(user, emit),
      );
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void _onAuthSignOut(AuthSignOut event, Emitter<AuthState> emit) async {
    try {
      final res = await _signOut(NoParams());
      res.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (_) => emit(AuthSignOutSuccess()),
      );
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void _isUserLoggedIn(
    AuthIsUserLoggedIn event,
    Emitter<AuthState> emit,
  ) async {
    final res = await _currentUser(NoParams());
    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (user) => _emitAuthSuccess(user, emit),
    );
  }

  void _emitAuthSuccess(User user, Emitter<AuthState> emit) {
    _appUserCubit.updateUserStatus(user);
    emit(AuthSuccess(user));
  }
}

// ignore_for_file: dead_code
import 'package:firebase_flutter/core/common/entities/user.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_user_state.dart';

class AppUserCubit extends Cubit<AppUserState> {
  AppUserCubit() : super(AppUserInitial());

  void updateUserStatus(User user){
    // ignore: unnecessary_null_comparison
    if (user == null) {
      emit(AppUserInitial());
    }else{
      emit(AppUserLoggedIn(user));
    }
  }
}

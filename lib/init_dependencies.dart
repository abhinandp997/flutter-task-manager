import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_flutter/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_flutter/core/network/connection_checker.dart';
import 'package:firebase_flutter/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_flutter/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:firebase_flutter/feature/auth/domain/repository/auth_repository.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/current_user.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/sign_in_with_google.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/sign_out.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/user_login.dart';
import 'package:firebase_flutter/feature/auth/domain/usecases/user_sign_up.dart';
import 'package:firebase_flutter/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_flutter/feature/task/data/datasources/task_local_data_source.dart';
import 'package:firebase_flutter/feature/task/data/datasources/task_remote_data_source.dart';
import 'package:firebase_flutter/feature/task/data/repository/task_repository_impl.dart';
import 'package:firebase_flutter/feature/task/domain/repository/task_repository.dart';
import 'package:firebase_flutter/feature/task/domain/usecases/get_all_tasks.dart';
import 'package:firebase_flutter/feature/task/domain/usecases/upload_task.dart';
import 'package:firebase_flutter/feature/task/presentation/bloc/task_bloc.dart';
import 'package:firebase_flutter/firebase_options.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();

  serviceLocator.registerLazySingleton<FirebaseAuth>(
    () => FirebaseAuth.instance,
  );

  serviceLocator.registerLazySingleton<GoogleSignIn>(
    () => GoogleSignIn.instance,
  );

  serviceLocator.registerFactory(() => InternetConnection());
  serviceLocator.registerFactory<ConnectionChecker>(
    () => ConnectionCheckerImpl(serviceLocator()),
  );

  serviceLocator.registerLazySingleton(() => AppUserCubit());

  await Hive.initFlutter();
  await Hive.openBox('tasks');
  serviceLocator.registerLazySingleton(() => Hive.box('tasks'));

  _initAuth();
  _initTask();
}

void _initAuth() {
  serviceLocator
    //Datasource
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        auth: serviceLocator(),
        googleSignIn: serviceLocator(),
      ),
    )
    //repository
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(serviceLocator(), serviceLocator()),
    )
    //Usecases
    ..registerLazySingleton(() => UserSignUp(serviceLocator()))
    ..registerLazySingleton(() => UserLogin(serviceLocator()))
    ..registerLazySingleton(() => SignInWithGoogle(serviceLocator()))
    ..registerLazySingleton(() => SignOut(serviceLocator()))
    ..registerLazySingleton(() => CurrentUser(serviceLocator()))
    //Bloc
    ..registerFactory(
      () => AuthBloc(
        userSignUp: serviceLocator(),
        userLogin: serviceLocator(),
        signInWithGoogle: serviceLocator(),
        signOut: serviceLocator(),
        currentUser: serviceLocator(),
        appUserCubit: serviceLocator(),
      ),
    );
}

void _initTask() {
  serviceLocator
    ..registerLazySingleton<TaskRemoteDataSource>(
      () => TaskRemoteDataSourceImpl(),
    )
    ..registerLazySingleton<TaskLocalDataSource>(
      () => TaskLocalDataSourceImpl(serviceLocator()),
    )
    ..registerLazySingleton<TaskRepository>(
      () => TaskRepositoryImpl(
        serviceLocator(),
        serviceLocator(),
        serviceLocator(),
      ),
    )
    ..registerLazySingleton(() => UploadTask(serviceLocator()))
    ..registerLazySingleton(() => GetAllTasks(serviceLocator()))
    ..registerFactory(
      () =>
          TaskBloc(uploadTask: serviceLocator(), getAllTasks: serviceLocator()),
    );
}

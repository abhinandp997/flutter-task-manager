import 'package:firebase_flutter/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_flutter/core/theme/theme.dart';
import 'package:firebase_flutter/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_flutter/feature/task/presentation/bloc/task_bloc.dart';
import 'package:firebase_flutter/feature/task/presentation/pages/home_page.dart';
import 'package:firebase_flutter/feature/auth/presentation/pages/login_page.dart';
// import 'package:firebase_flutter/feature/auth/presentation/widgets/auth_gate.dart';
import 'package:firebase_flutter/init_dependencies.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  debugPrint = (String? message, {int? wrapWidth}) {
    if (message != null && message.startsWith('I/flutter')) {
      return;
    }
    debugPrintSynchronously(message ?? '');
  };

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => serviceLocator<AuthBloc>()),
        BlocProvider(create: (context) => serviceLocator<AppUserCubit>()),
        BlocProvider(create: (context) => serviceLocator<TaskBloc>(),)
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Firebase',
      theme: AppTheme.appTheme,
      // home: const AuthGate(),
      home: BlocSelector<AppUserCubit, AppUserState, bool>(
        selector: (state) {
          return state is AppUserLoggedIn;
        },
        builder: (context, isLoggedIn) {
          if (isLoggedIn) {
            return MyHomePage();
          }
          return const LoginPage();
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

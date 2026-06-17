import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/core/common/widgets/loader.dart';
import 'package:firebase_flutter/core/utils/show_snack_bar.dart';
import 'package:firebase_flutter/core/utils/utils.dart';
import 'package:firebase_flutter/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_flutter/feature/task/presentation/bloc/task_bloc.dart';
import 'package:firebase_flutter/feature/task/presentation/pages/add_new_task.dart';
import 'package:firebase_flutter/feature/auth/presentation/pages/login_page.dart';
import 'package:firebase_flutter/feature/task/presentation/widgets/task_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class MyHomePage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => const MyHomePage());
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();

    context.read<TaskBloc>().add(TaskGetAllTasks());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSignOutSuccess) {
          Navigator.pushAndRemoveUntil(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('My Tasks'),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddNewTask()),
                  );
                },
                icon: const Icon(CupertinoIcons.add),
              ),
              IconButton(
                onPressed: () async {
                  if (!context.mounted) return;
                  context.read<AuthBloc>().add(AuthSignOut());
                },
                icon: const Icon(Icons.logout),
              ),
            ],
          ),
          body: user == null
              ? const Center(child: Text("User not logged in"))
              : Center(
                  child: Column(
                    children: [
                      // const DateSelector(),
                      BlocConsumer<TaskBloc, TaskState>(
                        listener: (context, state) {
                          if (state is TaskFailure) {
                            print("TaskFailure ${state.error}");
                            showSnackBar(context, state.error);
                          }
                        },
                        builder: (context, state) {
                          if (state is TaskLoading) {
                            return Expanded(child: const Loader());
                          }

                          if (state is TaskDisplaySuccess) {
                            if (state.tasks.isEmpty) {
                              return Expanded(
                                child: const Center(
                                  child: Text("No Tasks Available!"),
                                ),
                              );
                            }

                            return Expanded(
                              child: ListView.builder(
                                itemCount: state.tasks.length,
                                itemBuilder: (context, index) {
                                  final task = state.tasks[index];
                                  return Dismissible(
                                    key: ValueKey(task.id),
                                    onDismissed: (_) {},
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: TaskCard(
                                            color: hexToColor(task.color),
                                            headerText: task.title,
                                            descriptionText: task.description,
                                            scheduledDate: DateFormat(
                                              'dd MM yyyy',
                                            ).format(task.date),
                                          ),
                                        ),
                                        Container(
                                          height: 30,
                                          width: 30,
                                          decoration: BoxDecoration(
                                            color: strengthenColor(
                                              hexToColor(task.color),
                                              0.69,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.all(12.0),
                                          child: Text(
                                            '10:00AM',
                                            style: TextStyle(fontSize: 17),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

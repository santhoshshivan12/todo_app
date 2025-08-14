import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/presentation/pages/home_page.dart';

import 'data/hive/hive_init.dart';
import 'data/repositories/todo_repository.dart';
import 'logic/todo_cubit/todo_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveInit.init();

  final todoRepository = TodoRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<TodoCubit>(
          create: (_) => TodoCubit(todoRepository)..loadTodos(),
        ),
      ],
      child: MyApp(), // ✅ MaterialApp inside MyApp
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

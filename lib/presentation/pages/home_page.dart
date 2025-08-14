import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/data/models/todo_model.dart';
import '../../../logic/todo_cubit/todo_cubit.dart';
import '../../../logic/todo_cubit/todo_state.dart';
import '../widgets/todo_item.dart';
import 'add_todo_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Todo App")),
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state.todos.isEmpty) {
            return const Center(child: Text("No todos yet."));
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 16.0),
            child: ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                return TodoItem(todo: state.todos[index], index: index);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Color(0xff17a1a1),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddTodoDialog(
              onSave: (title, description,date) {
                context.read<TodoCubit>().addTodo(TodoModel(title: title, description: description, createdAt:date));
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

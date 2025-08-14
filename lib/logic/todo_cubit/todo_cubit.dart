import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_state.dart';
import '../../data/repositories/todo_repository.dart';
import '../../data/models/todo_model.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository repository;

  TodoCubit(this.repository) : super(TodoState(todos: []));

  void loadTodos() {
    emit(state.copyWith(todos: repository.getTodos()));
  }

  Future<void> addTodo(TodoModel todo) async {
    await repository.addTodo(todo);
    loadTodos();
  }

  Future<void> deleteTodoAt(int index) async {
    await repository.deleteTodoAt(index);
    loadTodos();
  }
}

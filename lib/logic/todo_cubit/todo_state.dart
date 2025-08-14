import '../../data/models/todo_model.dart';

class TodoState {
  final List<TodoModel> todos;
  final bool isLoading;

  TodoState({required this.todos, this.isLoading = false});

  TodoState copyWith({List<TodoModel>? todos, bool? isLoading}) {
    return TodoState(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

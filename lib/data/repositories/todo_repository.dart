import 'package:hive/hive.dart';
import '../models/todo_model.dart';
import '../../core/constants/hive_boxes.dart';

class TodoRepository {
  final Box<TodoModel> _todoBox = Hive.box<TodoModel>(HiveBoxes.todoBox);

  List<TodoModel> getTodos() => _todoBox.values.toList();

  Future<void> addTodo(TodoModel todo) async {
    await _todoBox.add(todo);
  }

  Future<void> updateTodo(int index, TodoModel todo) async {
    await _todoBox.putAt(index, todo);
  }

  Future<void> deleteTodoAt(int index) async {
    await _todoBox.deleteAt(index);
  }
}

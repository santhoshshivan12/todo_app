import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo_model.dart';
import '../../core/constants/hive_boxes.dart';

class HiveInit {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TodoModelAdapter());
    await Hive.openBox<TodoModel>(HiveBoxes.todoBox);
  }
}

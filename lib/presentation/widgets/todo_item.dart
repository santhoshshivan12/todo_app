import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todo/data/models/todo_model.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({super.key, required this.todo, required this.index});

  final TodoModel todo;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 4),)
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0xff17a1a1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.flag_outlined),
                      Text("Todo Item ${index + 1}"),
                    ],
                  ),
                  Icon(Icons.delete_outline),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.radio_button_on_outlined, size: 18),
                    SizedBox(width: 10),
                    Text(todo.title),
                  ],
                ),
                SizedBox(height: 20),
                Divider(),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.alarm,size: 14,),
                        Text(DateFormat('hh:mm a').format(todo.createdAt)),
                      ],
                    ),
                    Text(DateFormat('E dd MMM yyyy').format(todo.createdAt)),
                  ],
                ),

              ],
            ),
          )
        ],
      ),
    );
  }
}

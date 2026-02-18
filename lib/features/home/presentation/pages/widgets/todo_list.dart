import 'package:flutter/material.dart';
import 'package:technical_test/features/home/data/models/todo_model.dart';
import 'package:technical_test/features/home/presentation/pages/widgets/todo_list_item.dart';

class TodoList extends StatelessWidget {
  final List<TodoModel> todoList;

  const TodoList({super.key, required this.todoList});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: todoList.length,
      itemBuilder: (BuildContext ctx, int position) {
        return TodoListItem(todo: todoList[position]);
      },
    );
  }
}

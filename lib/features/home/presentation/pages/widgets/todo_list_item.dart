import 'package:flutter/material.dart';
import 'package:technical_test/features/details/presentation/pages/details_page.dart';
import 'package:technical_test/features/home/data/models/todo_model.dart';

class TodoListItem extends StatelessWidget {
  final TodoModel todo;

  const TodoListItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailsPage(todo: todo)),
        );
      },
      child: Container(
        padding: EdgeInsetsGeometry.symmetric(vertical: 16.0, horizontal: 16.0),
        margin: EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(16), // radius in pixels
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "User ID: ${todo.userId}",
              style: TextStyle(color: Colors.black, fontSize: 16.0),
            ),
            Text(
              "Post ID: ${todo.id}",
              style: TextStyle(color: Colors.black, fontSize: 16.0),
            ),
            Text(
              "Post Title: ${todo.title}",
              style: TextStyle(color: Colors.black, fontSize: 16.0),
            ),
            Text(
              "Is Completed: ${todo.completed ? "Yes" : "No"}",
              style: TextStyle(color: Colors.black, fontSize: 16.0),
            ),
          ],
        ),
      ),
    );
  }
}

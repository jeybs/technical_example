import 'package:flutter/material.dart';
import 'package:technical_test/features/home/data/models/todo_model.dart';
import 'package:technical_test/features/home/presentation/pages/widgets/todo_list_item.dart';

class DetailsPage extends StatelessWidget {
  final TodoModel todo;

  const DetailsPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[50],
        elevation: 0.0,
        title: Text(
          "Details Page",
          style: TextStyle(
            fontSize: 18.0,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: EdgeInsetsGeometry.symmetric(
            vertical: 16.0,
            horizontal: 16.0,
          ),
          margin: EdgeInsets.only(bottom: 16.0),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(16), // radius in pixels
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
      ),
    );
  }
}

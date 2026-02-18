import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:technical_test/features/home/data/models/todo_model.dart';

/// Data source for fetching todos public api
class TodoDatasourceImpl {

  const TodoDatasourceImpl();

  /// Method for call todo list public API
  Future<List<TodoModel>> fetchTodoList() async {
    try {
      List<TodoModel> todoList = [];

      final link = Uri.https('jsonplaceholder.typicode.com', '/todos');

      final Response response = await get(
        link,
        headers: <String, String>{
          'Accept': 'application/json',
          'User-Agent': 'technical_test_flutter_app/1.0',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> dataList = jsonDecode(response.body);

        for (dynamic todo in dataList) {
          todoList.add(
            new TodoModel(
              userId: todo['userId'],
              id: todo['id'],
              title: todo['title'],
              completed: todo['completed'],
            ),
          );
        }
      }

      return todoList;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return [];
    }
  }
}

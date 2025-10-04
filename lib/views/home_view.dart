import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/todo_controller.dart';


class HomeView extends StatelessWidget {
  final TodoController todoController = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => ListView.builder(
      itemCount: todoController.tasks.length,
      itemBuilder: (context, index) {
        final task = todoController.tasks[index];
        return ListTile(
          leading: Checkbox(
            value: task.isDone,
            onChanged: (_) => todoController.toggleTask(index),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.isDone
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          trailing: IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: () => todoController.deleteTask(index),
          ),
        );
      },
    ));
  }
}

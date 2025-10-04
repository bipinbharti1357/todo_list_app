import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';

class AddTaskView extends StatelessWidget {
  final TodoController todoController = Get.find();
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: textController,
            decoration: InputDecoration(
              labelText: 'Enter new task',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              todoController.addTask(textController.text);
              textController.clear();
              Get.snackbar("Success", "Task added!");
            },
            child: Text("Add Task"),
          )
        ],
      ),
    );
  }
}

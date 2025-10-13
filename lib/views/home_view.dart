import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import '../controllers/todo_controller.dart';

class HomeView extends StatelessWidget {
  final TodoController todoController = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final tasks = todoController.tasks;

      if (tasks.isEmpty) {
        // ✅ Modern "No Data" animation view
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/lottie/no_data_found.json',
                width: 200,
                height: 200,
                repeat: true,
              ),
              SizedBox(height: 16),
              Text(
                "No tasks yet!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text(
                "Tap the + button to add your first task",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }

      // ✅ Otherwise show the list of tasks
      return ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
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
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (task.category != null)
                  Text("Category: ${task.category}", style: TextStyle(color: Colors.grey)),
                if (task.date != null)
                  Text("Date: ${DateFormat('yMMMd').format(task.date!)}"),
                if (task.time != null)
                  Text("Time: ${task.time}", style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => todoController.deleteTask(index),
            ),
          );
        },
      );
    });
  }
}

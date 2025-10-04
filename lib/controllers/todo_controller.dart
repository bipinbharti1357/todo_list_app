import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/task.dart';

class TodoController extends GetxController {
  var tasks = <Task>[].obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Load saved tasks
    List? storedTasks = storage.read<List>('tasks');
    if (storedTasks != null) {
      tasks.value = storedTasks.map((e) => Task.fromJson(e)).toList();
    }

    // Listen for changes & save
    ever(tasks, (_) {
      storage.write('tasks', tasks.map((e) => e.toJson()).toList());
    });
  }

  void addTask(String title) {
    if (title.isNotEmpty) {
      tasks.add(Task(title: title));
    }
  }

  void toggleTask(int index) {
    tasks[index].isDone = !tasks[index].isDone;
    tasks.refresh();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
  }
}

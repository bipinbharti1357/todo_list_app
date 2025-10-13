import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/task.dart';

class TodoController extends GetxController {
  var tasks = <Task>[].obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    List? storedTasks = storage.read<List>('tasks');
    if (storedTasks != null) {
      tasks.value = storedTasks.map((e) => Task.fromJson(e)).toList();
    }

    ever(tasks, (_) {
      storage.write('tasks', tasks.map((e) => e.toJson()).toList());
    });
  }

  void addTask(String title) {
    if (title.isNotEmpty) {
      tasks.add(Task(title: title));
    }
  }

  // 🔥 New method with details
  void addTaskWithDetails({
    required String title,
    DateTime? date,
    String? time,
    String? category,
  }) {
    tasks.add(Task(
      title: title,
      date: date,
      time: time,
      category: category,
    ));
  }

  void toggleTask(int index) {
    tasks[index].isDone = !tasks[index].isDone;
    tasks.refresh();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
  }
}

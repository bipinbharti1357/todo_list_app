import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';
import 'package:intl/intl.dart';

class AddTaskView extends StatefulWidget {
  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  final TodoController todoController = Get.find();
  final TextEditingController titleController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedCategory;

  final categories = ['Work', 'Personal', 'Shopping', 'Other'];

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  void _saveTask() {
    final title = titleController.text.trim();
    if (title.isEmpty) {
      Get.snackbar("Error", "Please enter a task title");
      return;
    }

    todoController.addTaskWithDetails(
      title: title,
      date: selectedDate,
      time: selectedTime != null
          ? selectedTime!.format(context)
          : null,
      category: selectedCategory,
    );

    titleController.clear();
    selectedDate = null;
    selectedTime = null;
    selectedCategory = null;

    Get.snackbar("Success", "Task added successfully!");
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.calendar_today),
                    label: Text(selectedDate == null
                        ? 'Pick Date'
                        : DateFormat('yMMMd').format(selectedDate!)),
                    onPressed: _pickDate,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.access_time),
                    label: Text(selectedTime == null
                        ? 'Pick Time'
                        : selectedTime!.format(context)),
                    onPressed: _pickTime,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              items: categories
                  .map((cat) =>
                  DropdownMenuItem(value: cat, child: Text(cat)))
                  .toList(),
              decoration: InputDecoration(
                labelText: 'Select Category',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() => selectedCategory = value);
              },
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.save),
              label: Text("Add Task"),
              onPressed: _saveTask,
            ),
          ],
        ),
      ),
    );
  }
}

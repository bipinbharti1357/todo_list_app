class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});

  // Convert Task to Map
  Map<String, dynamic> toJson() => {
    'title': title,
    'isDone': isDone,
  };

  // Convert Map back to Task
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      isDone: json['isDone'],
    );
  }
}

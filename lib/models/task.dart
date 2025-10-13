class Task {
  String title;
  bool isDone;
  DateTime? date;
  String? time;
  String? category;

  Task({
    required this.title,
    this.isDone = false,
    this.date,
    this.time,
    this.category,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'isDone': isDone,
    'date': date?.toIso8601String(),
    'time': time,
    'category': category,
  };

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      isDone: json['isDone'] ?? false,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      time: json['time'],
      category: json['category'],
    );
  }
}

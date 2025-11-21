class TaskModel {
  static const String taskCollection = 'tasks';
  TaskModel({
    this.id,
    this.title,
    this.description,
    this.date,
    this.priority,
    this.isCompleted = false,
  });
  TaskModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        date: DateTime.fromMillisecondsSinceEpoch(json['date']),
        priority: json['priority'],
        isCompleted: json['isCompleted'],
      );

  String? id;
  String? title;
  String? description;
  DateTime? date;
  int? priority;
  bool? isCompleted;

  Map<String, dynamic> toJson() {
    final DateTime justDate = DateTime(date!.year, date!.month, date!.day);
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': justDate.millisecondsSinceEpoch,
      'priority': priority,
      'isCompleted': isCompleted,
    };
  }
}

class TodoModel {
  final int id;
  final bool isCompleted;//add some comment here
  final String task;
  TodoModel({required this.id, required this.isCompleted, required this.task});
  //this is a new line

  TodoModel copyWith({int? id, bool? isCompleted, String? task}) {
    return TodoModel(
      id: id ?? this.id,
      isCompleted: isCompleted ?? this.isCompleted,
      task: task ?? this.task,
    );
  }
}

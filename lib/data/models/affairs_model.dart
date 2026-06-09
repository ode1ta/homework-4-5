class AffairsModel {
  AffairsModel({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  final int id;
  final String todo;
  final bool completed;
  final int userId;

  factory AffairsModel.fromJson(Map<String, dynamic> json) {
    return AffairsModel(
      id: json["id"],
      todo: json["todo"],
      completed: json["completed"],
      userId: json["userId"],
    );
  }
}

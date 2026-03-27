class Model {
  final int id;
  final String title;
  final bool completed;

  Model({required this.id, required this.title, required this.completed});

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      id: json['id'] as int,
      title: (json['title'] ?? json['todo']) as String,
      completed: json['completed'] as bool,
    );
  }
}
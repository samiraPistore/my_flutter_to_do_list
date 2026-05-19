// ignore_for_file: public_member_api_docs, sort_constructors_first

class Task {
  final int id;
  final String title;
  final String description;
  bool isDone;

  Task({
    required this.id, 
    required this.title,
    required this.description,

    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'isDone': isDone,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      isDone: json['isDone'] as bool,
    );
  }
}

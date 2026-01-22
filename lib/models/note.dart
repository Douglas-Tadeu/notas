class Note {
  final int? id;
  final String title;
  final String description;
  final String date;

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.date,
  });

  factory Note.fromMap(Map<String, dynamic> json) => Note(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        date: json['date'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
    };
  }
}

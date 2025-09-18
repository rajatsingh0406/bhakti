class ThoughtModel {
  final String? author;
  final String? createdAt;
  final String? date;
  final String? thought;

  ThoughtModel({
    this.author,
    this.createdAt,
    this.date,
    this.thought,
  });

  /// From Firestore (Map -> Model)
  factory ThoughtModel.fromMap(Map<String, dynamic> map) {
    return ThoughtModel(
      author: map['author'] as String?,
      createdAt: map['createdAt'] as String?,
      date: map['date'] as String?,
      thought: map['thought'] as String?,
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'author': author,
      'createdAt': createdAt,
      'date': date,
      'thought': thought,
    };
  }
}

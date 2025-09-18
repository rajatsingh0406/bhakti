class VratModel {
  Map<String, String>? category;
  Map<String, String>? title;
  String? createdAt;
  Map<String, String>? description;
  Map<String, String>? story;
  Map<String, String>? day;
  Map<String, String>? deity;
  String? id;
  String? imageUrl;

  VratModel({
    this.category,
    this.title,
    this.createdAt,
    this.description,
    this.story,
    this.day,
    this.deity,
    this.id,
    this.imageUrl,
  });

  /// From Firestore (Map -> Model)
  factory VratModel.fromMap(Map<String, dynamic> map) {
    return VratModel(
      category: (map['category'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      title: (map['title'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      createdAt: map['createdAt'] as String?,
      description: (map['description'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      story: (map['story'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      day: (map['day'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      deity: (map['deity'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      id: map['id'] as String?,
      imageUrl: map['imageUrl'] as String?,
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'title': title,
      'createdAt': createdAt,
      'description': description,
      'story': story,
      'day': day,
      'deity': deity,
      'id': id,
      'imageUrl': imageUrl,
    };
  }
}

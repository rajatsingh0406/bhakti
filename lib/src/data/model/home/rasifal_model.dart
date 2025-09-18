class RashifalModel {
  String? id;
  String? imageUrl;
  Map<String, RashifalItem>? rashifal;

  RashifalModel({
    this.id,
    this.imageUrl,
    this.rashifal,
  });

  /// From Firestore (Map -> Model)
  factory RashifalModel.fromMap(Map<String, dynamic> map) {
    return RashifalModel(
      id: map['id'] as String?,
      imageUrl: map['imageUrl'] as String?,
      rashifal: (map['rashifal'] as Map?)?.map(
        (k, v) => MapEntry(
          k.toString(),
          RashifalItem.fromMap(v as Map<String, dynamic>),
        ),
      ),
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'rashifal': rashifal?.map((k, v) => MapEntry(k, v.toMap())),
    };
  }
}

class RashifalItem {
  Map<String, String>? title;
  Map<String, String>? rasifal;
  String? imageUrl;

  RashifalItem({
    this.title,
    this.rasifal,
    this.imageUrl,
  });

  factory RashifalItem.fromMap(Map<String, dynamic> map) {
    return RashifalItem(
      title: (map['title'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      rasifal: (map['rasifal'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      imageUrl: map['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'rasifal': rasifal,
      'imageUrl': imageUrl,
    };
  }
}

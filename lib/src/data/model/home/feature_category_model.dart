class FeatureCategoryModel {
  final String imageUrl;
  final Map<String, String> title;

  FeatureCategoryModel({
    required this.imageUrl,
    required this.title,
  });

  /// From Firestore (Map -> Model)
  factory FeatureCategoryModel.fromMap(Map<String, dynamic> map) {
    return FeatureCategoryModel(
      imageUrl: map['imageUrl'] ?? '',
      title: Map<String, String>.from(map['title'] ?? {}),
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'title': title,
    };
  }
}

class WallpaperModel {
  final String? id;
  final String? imageUrl;
  final String? godName;
  final int? likes;
  final int? downloads;
  final int? views;
  final String? createdAt;

  WallpaperModel({
    this.id,
    this.imageUrl,
    this.godName,
    this.likes,
    this.downloads,
    this.views,
    this.createdAt,
  });

  /// From Firestore (Map -> Model)
  factory WallpaperModel.fromMap(Map<String, dynamic> map) {
    return WallpaperModel(
      id: map['id'] as String?,
      imageUrl: map['imageUrl'] as String?,
      godName: map['godName'] as String?,
      likes: map['likes'] as int?,
      downloads: map['downloads'] as int?,
      views: map['views'] as int?,
      createdAt: map['createdAt'] as String?,
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'godName': godName,
      'likes': likes,
      'downloads': downloads,
      'views': views,
      'createdAt': createdAt,
    };
  }
}

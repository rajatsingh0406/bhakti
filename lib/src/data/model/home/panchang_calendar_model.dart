class PanchangCalendarModel {
  Map<String, String>? month;
  int? year;
  String? createdAt;
  String? calendarImageUrl;
  List<Festival>? festivals;

  PanchangCalendarModel({
    this.month,
    this.year,
    this.createdAt,
    this.calendarImageUrl,
    this.festivals,
  });

  /// From Firestore (Map -> Model)
  factory PanchangCalendarModel.fromMap(Map<String, dynamic> map) {
    return PanchangCalendarModel(
      month: (map['month'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
      year: map['year'] is int ? map['year'] : int.tryParse(map['year'].toString()),
      createdAt: map['createdAt'] as String?,
      calendarImageUrl: map['calendarImageUrl'] as String?,
      festivals: (map['festivals'] as List?)
          ?.map((e) => Festival.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// To Firestore (Model -> Map)
  Map<String, dynamic> toMap() {
    return {
      'month': month,
      'year': year,
      'createdAt': createdAt,
      'calendarImageUrl': calendarImageUrl,
      'festivals': festivals?.map((e) => e.toMap()).toList(),
    };
  }
}

class Festival {
  String? date;
  Map<String, String>? name;

  Festival({
    this.date,
    this.name,
  }); 

  factory Festival.fromMap(Map<String, dynamic> map) {
    return Festival(
      date: map['date'] as String?,
      name: (map['name'] as Map?)?.map((k, v) => MapEntry(k.toString(), v.toString())),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'name': name,
    };
  }
}

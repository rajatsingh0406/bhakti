class JapMala {
  final int count;
  final DateTime createdAt;
  final Description description;
  final String id;
  final List<NameEntry> names;

  JapMala({
    required this.count,
    required this.createdAt,
    required this.description,
    required this.id,
    required this.names,
  });

  factory JapMala.fromMap(Map<String, dynamic> map) {
    return JapMala(
      count: map['count'] ?? 0,
      createdAt: DateTime.parse(map['createdAt']),
      description: Description.fromMap(map['description']),
      id: map['id'] ?? '',
      names: map['names'] != null
          ? List<NameEntry>.from(
              map['names'].map((x) => NameEntry.fromMap(x)))
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'count': count,
      'createdAt': createdAt.toIso8601String(),
      'description': description.toMap(),
      'id': id,
      'names': names.map((x) => x.toMap()).toList(),
    };
  }
}

class Description {
  final String en;
  final String hi;

  Description({required this.en, required this.hi});

  factory Description.fromMap(Map<String, dynamic> map) {
    return Description(
      en: map['en'] ?? '',
      hi: map['hi'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'en': en,
      'hi': hi,
    };
  }
}

class NameEntry {
  final String nameEn;
  final String nameHi;
  final String meaningEn;
  final String meaningHi;

  NameEntry({
    required this.nameEn,
    required this.nameHi,
    required this.meaningEn,
    required this.meaningHi,
  });

  factory NameEntry.fromMap(Map<String, dynamic> map) {
    return NameEntry(
      nameEn: map['name']?['en'] ?? '',
      nameHi: map['name']?['hi'] ?? '',
      meaningEn: map['meaning']?['en'] ?? '',
      meaningHi: map['meaning']?['hi'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': {'en': nameEn, 'hi': nameHi},
      'meaning': {'en': meaningEn, 'hi': meaningHi},
    };
  }
}

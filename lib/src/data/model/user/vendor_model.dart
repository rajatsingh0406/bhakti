class Vendor {
  final String? uid;
  final String? userName;
  final String? fullName;
  final String? profilePhotoUrl;
  final String? contactNumber;
  final String? email;
  final Location? location;
  final String? monument;
  final String? serviceType;
  List<BookedSlot>? bookedSlot;
  final List<String>? languagesSpoken;
  final int? experienceYears;
  final String? aboutMe;
  final String? asiLicenseNumber;
  final String? panNumber;
  final String? gstNumber;
  final KycDetails? kycDetails;
  final ServiceDetails? serviceDetails;
  final Ratings? ratings;
  final String? createdAt;
  final String? updatedAt;

  Vendor({
    this.uid,
    this.userName,
    this.fullName,
    this.profilePhotoUrl,
    this.contactNumber,
    this.email,
    this.location,
    this.monument,
    this.serviceType,
    this.bookedSlot,
    this.languagesSpoken,
    this.experienceYears,
    this.aboutMe,
    this.asiLicenseNumber,
    this.panNumber,
    this.gstNumber,
    this.kycDetails,
    this.serviceDetails,
    this.ratings,
    this.createdAt,
    this.updatedAt,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      uid: json['uid'] as String?,
      userName: json['userName'] as String?,
      fullName: json['fullName'] as String?,
      profilePhotoUrl: json['profilePhotoUrl'] as String?,
      contactNumber: json['contactNumber'] as String?,
      email: json['email'] as String?,
      location: json['location'] != null
          ? Location.fromJson(json['location'])
          : null,
      monument: json['monument'] as String?,
      serviceType: json['serviceType'] as String?,
      bookedSlot: (json['bookedSlot'] as List?)
          ?.map((e) => BookedSlot.fromJson(e))
          .toList(),
      languagesSpoken: (json['languagesSpoken'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      experienceYears: json['experienceYears'] as int?,
      aboutMe: json['aboutMe'] as String?,
      asiLicenseNumber: json['asiLicenseNumber'] as String?,
      panNumber: json['panNumber'] as String?,
      gstNumber: json['gstNumber'] as String?,
      kycDetails: json['kycDetails'] != null
          ? KycDetails.fromJson(json['kycDetails'])
          : null,
      serviceDetails: json['serviceDetails'] != null
          ? ServiceDetails.fromJson(json['serviceDetails'])
          : null,
      ratings: json['ratings'] != null
          ? Ratings.fromJson(json['ratings'])
          : null,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'userName': userName,
      'fullName': fullName,
      'profilePhotoUrl': profilePhotoUrl,
      'contactNumber': contactNumber,
      'email': email,
      'location': location?.toJson(),
      'monument': monument,
      'serviceType': serviceType,
      'bookedSlot': bookedSlot,
      'languagesSpoken': languagesSpoken,
      'experienceYears': experienceYears,
      'aboutMe': aboutMe,
      'asiLicenseNumber': asiLicenseNumber,
      'panNumber': panNumber,
      'gstNumber': gstNumber,
      'kycDetails': kycDetails?.toJson(),
      'serviceDetails': serviceDetails?.toJson(),
      'ratings': ratings?.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class BookedSlot {
  /// e.g. '2025-08-22' or ISO string; stored as string in your screenshot
  String? date;

  /// e.g. ['09:00 AM','12:00 PM']
  List<String>? timeSlot;

  BookedSlot({this.date, this.timeSlot});

  factory BookedSlot.fromJson(Map<String, dynamic> json) {
    return BookedSlot(
      date: (json['date']),
      timeSlot: (json['timeSlot'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'date': date, 'timeSlot': timeSlot};
  }
}

class Location {
  final String? city;
  final String? state;
  final String? country;
  final double? lat;
  final double? lng;

  Location({this.city, this.state, this.country, this.lat, this.lng});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'state': state,
      'country': country,
      'lat': lat,
      'lng': lng,
    };
  }
}

class ServiceDetails {
  final String? title;
  final String? description;
  final double? price;
  final String? currency;

  ServiceDetails({this.title, this.description, this.price, this.currency});

  factory ServiceDetails.fromJson(Map<String, dynamic> json) {
    return ServiceDetails(
      title: json['title'] as String?,
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'currency': currency,
    };
  }
}

class Ratings {
  final double? average;
  final int? totalReviews;

  Ratings({this.average, this.totalReviews});

  factory Ratings.fromJson(Map<String, dynamic> json) {
    return Ratings(
      average: (json['average'] as num?)?.toDouble(),
      totalReviews: json['totalReviews'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'average': average, 'totalReviews': totalReviews};
  }
}

class KycDetails {
  final String? documentType;
  final String? documentNumber;
  final String? documentUrl;

  KycDetails({this.documentType, this.documentNumber, this.documentUrl});

  factory KycDetails.fromJson(Map<String, dynamic> json) {
    return KycDetails(
      documentType: json['documentType'] as String?,
      documentNumber: json['documentNumber'] as String?,
      documentUrl: json['documentUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'documentType': documentType,
      'documentNumber': documentNumber,
      'documentUrl': documentUrl,
    };
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

//This class is for storing userName, loginTime, serviceToken
//it may update later
class UserData {
  final String username;
  final String serviceToken;
  UserData({
    required this.username,
    required this.serviceToken,
  });

  UserData copyWith({
    String? username,
    String? serviceToken,
  }) {
    return UserData(
      username: username ?? this.username,
      serviceToken: serviceToken ?? this.serviceToken,
    
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'serviceToken': serviceToken,
    };
  }

  factory UserData.fromMap(Map<String, dynamic> map) {
    return UserData(
      username: map['username'] as String,
      serviceToken: map['serviceToken'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserData.fromJson(String source) =>
      UserData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserData(username: $username, serviceToken: $serviceToken)';
  }

  @override
  bool operator ==(covariant UserData other) {
    if (identical(this, other)) return true;

    return other.username == username &&
        other.serviceToken == serviceToken;
  }

  @override
  int get hashCode {
    return username.hashCode ^
        serviceToken.hashCode;
  }
}

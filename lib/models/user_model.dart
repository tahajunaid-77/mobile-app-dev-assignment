import '../enums/gender_enum.dart';

class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final Gender gender;
  final String password;

  const UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.password,
  });

  String get fullName => '$firstName $lastName';

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'gender': gender.name,
      'password': password,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      email: map['email'] as String,
      gender: Gender.values.firstWhere((g) => g.name == map['gender']),
      password: map['password'] as String,
    );
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    Gender? gender,
    String? password,
  }) {
    return UserModel(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      password: password ?? this.password,
    );
  }
}

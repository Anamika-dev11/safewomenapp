import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String phone;
  final String occupation;
  final DateTime? dateOfBirth;
  final String gender;
  final String language;
  final String address;
  final String city;
  final String profilePhoto;
  final int safetyScore;
  final bool isVolunteer;
  final int checkInInterval;
  final bool reminderEnabled;
  final DateTime? createdAt;
  final DateTime? lastLogin;
  final bool isActive;

  const UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.occupation,
    this.dateOfBirth,
    required this.gender,
    required this.language,
    required this.address,
    required this.city,
    required this.profilePhoto,
    required this.safetyScore,
    required this.isVolunteer,
    required this.checkInInterval,
    required this.reminderEnabled,
    this.createdAt,
    this.lastLogin,
    required this.isActive,
  });

  /// Empty User
  factory UserModel.empty() {
    return const UserModel(
      uid: '',
      fullName: '',
      email: '',
      phone: '',
      occupation: '',
      dateOfBirth: null,
      gender: '',
      language: 'English',
      address: '',
      city: '',
      profilePhoto: '',
      safetyScore: 100,
      isVolunteer: false,
      checkInInterval: 30,
      reminderEnabled: true,
      createdAt: null,
      lastLogin: null,
      isActive: true,
    );
  }

  /// Convert Firestore document to UserModel
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      uid: documentId,
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      occupation: map['occupation'] ?? '',
      dateOfBirth: (map['dateOfBirth'] as Timestamp?)?.toDate(),
      gender: map['gender'] ?? '',
      language: map['language'] ?? 'English',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      profilePhoto: map['profilePhoto'] ?? '',
      safetyScore: map['safetyScore'] ?? 100,
      isVolunteer: map['isVolunteer'] ?? false,
      checkInInterval: map['checkInInterval'] ?? 30,
      reminderEnabled: map['reminderEnabled'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      lastLogin: (map['lastLogin'] as Timestamp?)?.toDate(),
      isActive: map['isActive'] ?? true,
    );
  }

  /// Convert UserModel to Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'occupation': occupation,
      'dateOfBirth': dateOfBirth != null
          ? Timestamp.fromDate(dateOfBirth!)
          : null,
      'gender': gender,
      'language': language,
      'address': address,
      'city': city,
      'profilePhoto': profilePhoto,
      'safetyScore': safetyScore,
      'isVolunteer': isVolunteer,
      'checkInInterval': checkInInterval,
      'reminderEnabled': reminderEnabled,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'lastLogin': lastLogin != null
          ? Timestamp.fromDate(lastLogin!)
          : FieldValue.serverTimestamp(),
      'isActive': isActive,
    };
  }

  /// Copy With
  UserModel copyWith({
    String? uid,
    String? fullName,
    String? email,
    String? phone,
    String? occupation,
    DateTime? dateOfBirth,
    String? gender,
    String? language,
    String? address,
    String? city,
    String? profilePhoto,
    int? safetyScore,
    bool? isVolunteer,
    int? checkInInterval,
    bool? reminderEnabled,
    DateTime? createdAt,
    DateTime? lastLogin,
    bool? isActive,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      occupation: occupation ?? this.occupation,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      language: language ?? this.language,
      address: address ?? this.address,
      city: city ?? this.city,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      safetyScore: safetyScore ?? this.safetyScore,
      isVolunteer: isVolunteer ?? this.isVolunteer,
      checkInInterval: checkInInterval ?? this.checkInInterval,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'UserModel(uid: $uid, fullName: $fullName, email: $email)';
  }
}

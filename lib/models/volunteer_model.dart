import 'package:cloud_firestore/cloud_firestore.dart';

class VolunteerModel {
  final String userId;

  final bool isVerified;
  final bool isAvailable;

  final List<String> skills;

  final String city;

  final double rating;

  final int totalHelps;

  final String verificationStatus;
  // Pending, Verified, Rejected

  final DateTime? registeredAt;

  const VolunteerModel({
    required this.userId,
    required this.isVerified,
    required this.isAvailable,
    required this.skills,
    required this.city,
    required this.rating,
    required this.totalHelps,
    required this.verificationStatus,
    this.registeredAt,
  });

  /// Empty Model
  factory VolunteerModel.empty() {
    return const VolunteerModel(
      userId: '',
      isVerified: false,
      isAvailable: false,
      skills: [],
      city: '',
      rating: 0.0,
      totalHelps: 0,
      verificationStatus: 'Pending',
      registeredAt: null,
    );
  }

  /// Firestore -> Model
  factory VolunteerModel.fromMap(Map<String, dynamic> map, String documentId) {
    return VolunteerModel(
      userId: documentId,
      isVerified: map['isVerified'] ?? false,
      isAvailable: map['isAvailable'] ?? false,
      skills: List<String>.from(map['skills'] ?? []),
      city: map['city'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      totalHelps: map['totalHelps'] ?? 0,
      verificationStatus: map['verificationStatus'] ?? 'Pending',
      registeredAt: (map['registeredAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'isVerified': isVerified,
      'isAvailable': isAvailable,
      'skills': skills,
      'city': city,
      'rating': rating,
      'totalHelps': totalHelps,
      'verificationStatus': verificationStatus,
      'registeredAt': registeredAt != null
          ? Timestamp.fromDate(registeredAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  VolunteerModel copyWith({
    String? userId,
    bool? isVerified,
    bool? isAvailable,
    List<String>? skills,
    String? city,
    double? rating,
    int? totalHelps,
    String? verificationStatus,
    DateTime? registeredAt,
  }) {
    return VolunteerModel(
      userId: userId ?? this.userId,
      isVerified: isVerified ?? this.isVerified,
      isAvailable: isAvailable ?? this.isAvailable,
      skills: skills ?? this.skills,
      city: city ?? this.city,
      rating: rating ?? this.rating,
      totalHelps: totalHelps ?? this.totalHelps,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      registeredAt: registeredAt ?? this.registeredAt,
    );
  }

  @override
  String toString() {
    return '''
VolunteerModel(
  userId: $userId,
  verified: $isVerified,
  available: $isAvailable,
  rating: $rating,
  totalHelps: $totalHelps
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VolunteerModel &&
          runtimeType == other.runtimeType &&
          userId == other.userId;

  @override
  int get hashCode => userId.hashCode;
}

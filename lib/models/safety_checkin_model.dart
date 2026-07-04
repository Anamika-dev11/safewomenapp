import 'package:cloud_firestore/cloud_firestore.dart';

class SafetyCheckInModel {
  final String checkInId;
  final String status;
  // Safe, Need Help, Missed

  final double latitude;
  final double longitude;

  final String message;

  final bool reminderSent;
  final bool emergencyTriggered;

  final DateTime? timestamp;

  const SafetyCheckInModel({
    required this.checkInId,
    required this.status,
    required this.latitude,
    required this.longitude,
    required this.message,
    required this.reminderSent,
    required this.emergencyTriggered,
    this.timestamp,
  });

  /// Empty Model
  factory SafetyCheckInModel.empty() {
    return const SafetyCheckInModel(
      checkInId: '',
      status: 'Safe',
      latitude: 0.0,
      longitude: 0.0,
      message: '',
      reminderSent: false,
      emergencyTriggered: false,
      timestamp: null,
    );
  }

  /// Firestore -> Model
  factory SafetyCheckInModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return SafetyCheckInModel(
      checkInId: documentId,
      status: map['status'] ?? 'Safe',
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      message: map['message'] ?? '',
      reminderSent: map['reminderSent'] ?? false,
      emergencyTriggered: map['emergencyTriggered'] ?? false,
      timestamp: (map['timestamp'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'latitude': latitude,
      'longitude': longitude,
      'message': message,
      'reminderSent': reminderSent,
      'emergencyTriggered': emergencyTriggered,
      'timestamp': timestamp != null
          ? Timestamp.fromDate(timestamp!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  SafetyCheckInModel copyWith({
    String? checkInId,
    String? status,
    double? latitude,
    double? longitude,
    String? message,
    bool? reminderSent,
    bool? emergencyTriggered,
    DateTime? timestamp,
  }) {
    return SafetyCheckInModel(
      checkInId: checkInId ?? this.checkInId,
      status: status ?? this.status,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      message: message ?? this.message,
      reminderSent: reminderSent ?? this.reminderSent,
      emergencyTriggered: emergencyTriggered ?? this.emergencyTriggered,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  String toString() {
    return '''
SafetyCheckInModel(
  checkInId: $checkInId,
  status: $status,
  latitude: $latitude,
  longitude: $longitude,
  reminderSent: $reminderSent,
  emergencyTriggered: $emergencyTriggered
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SafetyCheckInModel &&
          runtimeType == other.runtimeType &&
          checkInId == other.checkInId;

  @override
  int get hashCode => checkInId.hashCode;
}

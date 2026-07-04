import 'package:cloud_firestore/cloud_firestore.dart';

class VolunteerRequestModel {
  final String requestId;

  /// User who requested help
  final String requesterId;

  /// Volunteer who accepted the request
  /// Empty until someone accepts
  final String volunteerId;

  final double latitude;
  final double longitude;

  final String address;

  final String helpType;
  // Medical, Escort, Emergency, General, Other

  final String description;

  final String status;
  // Pending, Accepted, Rejected, Cancelled, Completed

  final bool emergency;
  final double volunteerDistance;
  final int estimatedArrivalTime;
  final String cancelReason;
  final String completionNote;

  final DateTime? requestedAt;
  final DateTime? acceptedAt;
  final DateTime? completedAt;

  const VolunteerRequestModel({
    required this.requestId,
    required this.requesterId,
    required this.volunteerId,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.helpType,
    required this.description,
    required this.status,
    required this.emergency,
    required this.volunteerDistance,
    required this.estimatedArrivalTime,
    required this.cancelReason,
    required this.completionNote,
    this.requestedAt,
    this.acceptedAt,
    this.completedAt,
  });

  /// Empty Model
  factory VolunteerRequestModel.empty() {
    return const VolunteerRequestModel(
      requestId: '',
      requesterId: '',
      volunteerId: '',
      latitude: 0.0,
      longitude: 0.0,
      address: '',
      helpType: 'General',
      description: '',
      status: 'Pending',
      emergency: false,
      volunteerDistance: 0,
      estimatedArrivalTime: 0,
      cancelReason: '',
      completionNote: '',
      requestedAt: null,
      acceptedAt: null,
      completedAt: null,
    );
  }

  /// Firestore -> Model
  factory VolunteerRequestModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return VolunteerRequestModel(
      requestId: documentId,
      requesterId: map['requesterId'] ?? '',
      volunteerId: map['volunteerId'] ?? '',
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      address: map['address'] ?? '',
      helpType: map['helpType'] ?? 'General',
      description: map['description'] ?? '',
      status: map['status'] ?? 'Pending',
      emergency: map['emergency'] ?? false,
      volunteerDistance: (map['volunteerDistance'] ?? 0).toDouble(),

      estimatedArrivalTime: map['estimatedArrivalTime'] ?? 0,

      cancelReason: map['cancelReason'] ?? '',

      completionNote: map['completionNote'] ?? '',
      requestedAt: (map['requestedAt'] as Timestamp?)?.toDate(),
      acceptedAt: (map['acceptedAt'] as Timestamp?)?.toDate(),
      completedAt: (map['completedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'requesterId': requesterId,
      'volunteerId': volunteerId,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'helpType': helpType,
      'description': description,
      'status': status,
      'emergency': emergency,
      'volunteerDistance': volunteerDistance,
      'estimatedArrivalTime': estimatedArrivalTime,
      'cancelReason': cancelReason,
      'completionNote': completionNote,
      'requestedAt': requestedAt != null
          ? Timestamp.fromDate(requestedAt!)
          : FieldValue.serverTimestamp(),
      'acceptedAt': acceptedAt != null ? Timestamp.fromDate(acceptedAt!) : null,
      'completedAt': completedAt != null
          ? Timestamp.fromDate(completedAt!)
          : null,
    };
  }

  /// CopyWith
  VolunteerRequestModel copyWith({
    String? requestId,
    String? requesterId,
    String? volunteerId,
    double? latitude,
    double? longitude,
    String? address,
    String? helpType,
    String? description,
    String? status,
    bool? emergency,
    double? volunteerDistance,
    int? estimatedArrivalTime,
    String? cancelReason,
    String? completionNote,
    DateTime? requestedAt,
    DateTime? acceptedAt,
    DateTime? completedAt,
  }) {
    return VolunteerRequestModel(
      requestId: requestId ?? this.requestId,
      requesterId: requesterId ?? this.requesterId,
      volunteerId: volunteerId ?? this.volunteerId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      helpType: helpType ?? this.helpType,
      description: description ?? this.description,
      status: status ?? this.status,
      emergency: emergency ?? this.emergency,
      volunteerDistance: volunteerDistance ?? this.volunteerDistance,

      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,

      cancelReason: cancelReason ?? this.cancelReason,

      completionNote: completionNote ?? this.completionNote,
      requestedAt: requestedAt ?? this.requestedAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  String toString() {
    return '''
VolunteerRequestModel(
  requestId: $requestId,
  requesterId: $requesterId,
  volunteerId: $volunteerId,
  status: $status,
  volunteerDistance:$volunteerDistance km,
  estimatedArrivalTime: $estimatedArrivalTime min,
  helpType: $helpType
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VolunteerRequestModel &&
          runtimeType == other.runtimeType &&
          requestId == other.requestId;

  @override
  int get hashCode => requestId.hashCode;
}

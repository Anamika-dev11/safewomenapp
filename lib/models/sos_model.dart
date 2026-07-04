import 'package:cloud_firestore/cloud_firestore.dart';

class SosModel {
  final String sosId;
  final String triggerType; // Manual, Voice, Watch
  final double latitude;
  final double longitude;
  final String emergencyMessage;
  final String audioUrl;
  final String videoUrl;
  final String status; // Active, Resolved
  final String resolvedBy;
  final int responseTime; // Seconds
  final Map<String, dynamic> guardianResponses;
  final DateTime? timestamp;

  const SosModel({
    required this.sosId,
    required this.triggerType,
    required this.latitude,
    required this.longitude,
    required this.emergencyMessage,
    required this.audioUrl,
    required this.videoUrl,
    required this.status,
    required this.resolvedBy,
    required this.responseTime,
    required this.guardianResponses,
    this.timestamp,
  });

  /// Empty Model
  factory SosModel.empty() {
    return const SosModel(
      sosId: '',
      triggerType: 'Manual',
      latitude: 0.0,
      longitude: 0.0,
      emergencyMessage: 'Emergency! I may be in danger.',
      audioUrl: '',
      videoUrl: '',
      status: 'Active',
      resolvedBy: '',
      responseTime: 0,
      guardianResponses: {},
      timestamp: null,
    );
  }

  /// Firestore -> Model
  factory SosModel.fromMap(Map<String, dynamic> map, String documentId) {
    return SosModel(
      sosId: documentId,
      triggerType: map['triggerType'] ?? 'Manual',
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      emergencyMessage: map['emergencyMessage'] ?? '',
      audioUrl: map['audioUrl'] ?? '',
      videoUrl: map['videoUrl'] ?? '',
      status: map['status'] ?? 'Active',
      resolvedBy: map['resolvedBy'] ?? '',
      responseTime: map['responseTime'] ?? 0,
      guardianResponses: Map<String, dynamic>.from(
        map['guardianResponses'] ?? {},
      ),
      timestamp: (map['timestamp'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'triggerType': triggerType,
      'latitude': latitude,
      'longitude': longitude,
      'emergencyMessage': emergencyMessage,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'status': status,
      'resolvedBy': resolvedBy,
      'responseTime': responseTime,
      'guardianResponses': guardianResponses,
      'timestamp': timestamp != null
          ? Timestamp.fromDate(timestamp!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  SosModel copyWith({
    String? sosId,
    String? triggerType,
    double? latitude,
    double? longitude,
    String? emergencyMessage,
    String? audioUrl,
    String? videoUrl,
    String? status,
    String? resolvedBy,
    int? responseTime,
    Map<String, dynamic>? guardianResponses,
    DateTime? timestamp,
  }) {
    return SosModel(
      sosId: sosId ?? this.sosId,
      triggerType: triggerType ?? this.triggerType,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      emergencyMessage: emergencyMessage ?? this.emergencyMessage,
      audioUrl: audioUrl ?? this.audioUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      status: status ?? this.status,
      resolvedBy: resolvedBy ?? this.resolvedBy,
      responseTime: responseTime ?? this.responseTime,
      guardianResponses: guardianResponses ?? this.guardianResponses,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  String toString() {
    return '''
SosModel(
  sosId: $sosId,
  triggerType: $triggerType,
  latitude: $latitude,
  longitude: $longitude,
  status: $status,
  responseTime: $responseTime
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SosModel &&
          runtimeType == other.runtimeType &&
          sosId == other.sosId;

  @override
  int get hashCode => sosId.hashCode;
}

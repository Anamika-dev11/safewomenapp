import 'package:cloud_firestore/cloud_firestore.dart';

class IncidentReportModel {
  final String reportId;
  final String userId;

  final bool isAnonymous;

  final String incidentType;
  // Harassment, Stalking, Theft, Unsafe Area, Violence, Other

  final String description;

  final double latitude;
  final double longitude;

  final String address;

  final List<String> mediaUrls;

  final String status;
  // Pending, Verified, Rejected, Resolved

  final int severity;
  // 1 = Low
  // 2 = Medium
  // 3 = High
  // 4 = Critical

  final DateTime? incidentDate;

  final DateTime? createdAt;

  const IncidentReportModel({
    required this.reportId,
    required this.userId,
    required this.isAnonymous,
    required this.incidentType,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.mediaUrls,
    required this.status,
    required this.severity,
    this.incidentDate,
    this.createdAt,
  });

  /// Empty Model
  factory IncidentReportModel.empty() {
    return const IncidentReportModel(
      reportId: '',
      userId: '',
      isAnonymous: true,
      incidentType: 'Other',
      description: '',
      latitude: 0.0,
      longitude: 0.0,
      address: '',
      mediaUrls: [],
      status: 'Pending',
      severity: 1,
      incidentDate: null,
      createdAt: null,
    );
  }

  /// Firestore -> Model
  factory IncidentReportModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return IncidentReportModel(
      reportId: documentId,
      userId: map['userId'] ?? '',
      isAnonymous: map['isAnonymous'] ?? true,
      incidentType: map['incidentType'] ?? 'Other',
      description: map['description'] ?? '',
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      address: map['address'] ?? '',
      mediaUrls: List<String>.from(map['mediaUrls'] ?? []),
      status: map['status'] ?? 'Pending',
      severity: map['severity'] ?? 1,
      incidentDate: (map['incidentDate'] as Timestamp?)?.toDate(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'isAnonymous': isAnonymous,
      'incidentType': incidentType,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'mediaUrls': mediaUrls,
      'status': status,
      'severity': severity,
      'incidentDate': incidentDate != null
          ? Timestamp.fromDate(incidentDate!)
          : null,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  IncidentReportModel copyWith({
    String? reportId,
    String? userId,
    bool? isAnonymous,
    String? incidentType,
    String? description,
    double? latitude,
    double? longitude,
    String? address,
    List<String>? mediaUrls,
    String? status,
    int? severity,
    DateTime? incidentDate,
    DateTime? createdAt,
  }) {
    return IncidentReportModel(
      reportId: reportId ?? this.reportId,
      userId: userId ?? this.userId,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      incidentType: incidentType ?? this.incidentType,
      description: description ?? this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      mediaUrls: mediaUrls ?? this.mediaUrls,
      status: status ?? this.status,
      severity: severity ?? this.severity,
      incidentDate: incidentDate ?? this.incidentDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return '''
IncidentReportModel(
  reportId: $reportId,
  incidentType: $incidentType,
  severity: $severity,
  status: $status
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IncidentReportModel &&
          runtimeType == other.runtimeType &&
          reportId == other.reportId;

  @override
  int get hashCode => reportId.hashCode;
}

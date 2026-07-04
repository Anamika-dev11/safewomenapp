import 'package:cloud_firestore/cloud_firestore.dart';

class RouteModel {
  final String routeId;
  final String userId;

  final GeoPoint startLocation;
  final GeoPoint destination;

  final String startAddress;
  final String destinationAddress;

  final String status;
  // Started, Completed, Cancelled

  final bool suspiciousDetected;
  final bool emergencyTriggered;

  final DateTime? startedAt;
  final DateTime? endedAt;

  const RouteModel({
    required this.routeId,
    required this.userId,
    required this.startLocation,
    required this.destination,
    required this.startAddress,
    required this.destinationAddress,
    required this.status,
    required this.suspiciousDetected,
    required this.emergencyTriggered,
    this.startedAt,
    this.endedAt,
  });

  /// Empty Model
  factory RouteModel.empty() {
    return RouteModel(
      routeId: '',
      userId: '',
      startLocation: const GeoPoint(0, 0),
      destination: const GeoPoint(0, 0),
      startAddress: '',
      destinationAddress: '',
      status: 'Started',
      suspiciousDetected: false,
      emergencyTriggered: false,
      startedAt: null,
      endedAt: null,
    );
  }

  /// Firestore -> Model
  factory RouteModel.fromMap(Map<String, dynamic> map, String documentId) {
    return RouteModel(
      routeId: documentId,
      userId: map['userId'] ?? '',
      startLocation: map['startLocation'] ?? const GeoPoint(0, 0),
      destination: map['destination'] ?? const GeoPoint(0, 0),
      startAddress: map['startAddress'] ?? '',
      destinationAddress: map['destinationAddress'] ?? '',
      status: map['status'] ?? 'Started',
      suspiciousDetected: map['suspiciousDetected'] ?? false,
      emergencyTriggered: map['emergencyTriggered'] ?? false,
      startedAt: (map['startedAt'] as Timestamp?)?.toDate(),
      endedAt: (map['endedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'startLocation': startLocation,
      'destination': destination,
      'startAddress': startAddress,
      'destinationAddress': destinationAddress,
      'status': status,
      'suspiciousDetected': suspiciousDetected,
      'emergencyTriggered': emergencyTriggered,
      'startedAt': startedAt != null
          ? Timestamp.fromDate(startedAt!)
          : FieldValue.serverTimestamp(),
      'endedAt': endedAt != null ? Timestamp.fromDate(endedAt!) : null,
    };
  }

  /// CopyWith
  RouteModel copyWith({
    String? routeId,
    String? userId,
    GeoPoint? startLocation,
    GeoPoint? destination,
    String? startAddress,
    String? destinationAddress,
    String? status,
    bool? suspiciousDetected,
    bool? emergencyTriggered,
    DateTime? startedAt,
    DateTime? endedAt,
  }) {
    return RouteModel(
      routeId: routeId ?? this.routeId,
      userId: userId ?? this.userId,
      startLocation: startLocation ?? this.startLocation,
      destination: destination ?? this.destination,
      startAddress: startAddress ?? this.startAddress,
      destinationAddress: destinationAddress ?? this.destinationAddress,
      status: status ?? this.status,
      suspiciousDetected: suspiciousDetected ?? this.suspiciousDetected,
      emergencyTriggered: emergencyTriggered ?? this.emergencyTriggered,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
    );
  }

  @override
  String toString() {
    return '''
RouteModel(
  routeId: $routeId,
  userId: $userId,
  status: $status,
  suspiciousDetected: $suspiciousDetected,
  emergencyTriggered: $emergencyTriggered
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RouteModel &&
          runtimeType == other.runtimeType &&
          routeId == other.routeId;

  @override
  int get hashCode => routeId.hashCode;
}

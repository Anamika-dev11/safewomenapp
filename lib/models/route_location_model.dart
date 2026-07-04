import 'package:cloud_firestore/cloud_firestore.dart';

class RouteLocationModel {
  final String locationId;
  final double latitude;
  final double longitude;
  final double speed;
  final double accuracy;
  final double heading;
  final double altitude;
  final DateTime? timestamp;

  const RouteLocationModel({
    required this.locationId,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.accuracy,
    required this.heading,
    required this.altitude,
    this.timestamp,
  });

  /// Empty Model
  factory RouteLocationModel.empty() {
    return const RouteLocationModel(
      locationId: '',
      latitude: 0.0,
      longitude: 0.0,
      speed: 0.0,
      accuracy: 0.0,
      heading: 0.0,
      altitude: 0.0,
      timestamp: null,
    );
  }

  /// Firestore -> Model
  factory RouteLocationModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return RouteLocationModel(
      locationId: documentId,
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      speed: (map['speed'] ?? 0).toDouble(),
      accuracy: (map['accuracy'] ?? 0).toDouble(),
      heading: (map['heading'] ?? 0).toDouble(),
      altitude: (map['altitude'] ?? 0).toDouble(),
      timestamp: (map['timestamp'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'speed': speed,
      'accuracy': accuracy,
      'heading': heading,
      'altitude': altitude,
      'timestamp': timestamp != null
          ? Timestamp.fromDate(timestamp!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  RouteLocationModel copyWith({
    String? locationId,
    double? latitude,
    double? longitude,
    double? speed,
    double? accuracy,
    double? heading,
    double? altitude,
    DateTime? timestamp,
  }) {
    return RouteLocationModel(
      locationId: locationId ?? this.locationId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      speed: speed ?? this.speed,
      accuracy: accuracy ?? this.accuracy,
      heading: heading ?? this.heading,
      altitude: altitude ?? this.altitude,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  String toString() {
    return '''
RouteLocationModel(
  locationId: $locationId,
  latitude: $latitude,
  longitude: $longitude,
  speed: $speed,
  accuracy: $accuracy,
  heading: $heading,
  altitude: $altitude
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RouteLocationModel &&
          runtimeType == other.runtimeType &&
          locationId == other.locationId;

  @override
  int get hashCode => locationId.hashCode;
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/route_model.dart';

class RoutesDummy {
  RoutesDummy._();

  static final List<RouteModel> routes = [
    RouteModel(
      routeId: "route001",
      userId: "user001",
      startLocation: const GeoPoint(26.1445, 91.7362),
      destination: const GeoPoint(26.1760, 91.7625),
      startAddress: "Baihata Chariali",
      destinationAddress: "Cotton University, Guwahati",
      status: "Completed",
      suspiciousDetected: false,
      emergencyTriggered: false,
      startedAt: DateTime.now().subtract(const Duration(minutes: 35)),
      endedAt: DateTime.now(),
    ),

    RouteModel(
      routeId: "route002",
      userId: "user001",
      startLocation: const GeoPoint(26.1500, 91.7420),
      destination: const GeoPoint(26.1805, 91.7690),
      startAddress: "Panbazar",
      destinationAddress: "Assam Engineering College",
      status: "Started",
      suspiciousDetected: false,
      emergencyTriggered: false,
      startedAt: DateTime.now().subtract(const Duration(minutes: 10)),
      endedAt: null,
    ),

    RouteModel(
      routeId: "route003",
      userId: "user001",
      startLocation: const GeoPoint(26.1600, 91.7500),
      destination: const GeoPoint(26.1900, 91.7800),
      startAddress: "Dispur",
      destinationAddress: "Ganeshguri",
      status: "Cancelled",
      suspiciousDetected: true,
      emergencyTriggered: true,
      startedAt: DateTime.now().subtract(const Duration(minutes: 20)),
      endedAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
  ];
}

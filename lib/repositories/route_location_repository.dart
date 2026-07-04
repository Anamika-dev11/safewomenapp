import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/route_location_model.dart';
import '../services/firebase_service.dart';

class RouteLocationRepository {
  RouteLocationRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _routes = "route_tracking";
  static const String _locations = "locations";

  /// Add Location
  static Future<void> addLocation({
    required String userId,
    required String routeId,
    required RouteLocationModel location,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_routes)
        .doc(routeId)
        .collection(_locations)
        .doc(location.locationId)
        .set(location.toMap());
  }

  /// Get One Location
  static Future<RouteLocationModel?> getLocation({
    required String userId,
    required String routeId,
    required String locationId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_routes)
        .doc(routeId)
        .collection(_locations)
        .doc(locationId)
        .get();

    if (!doc.exists) return null;

    return RouteLocationModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Locations
  static Future<List<RouteLocationModel>> getLocations({
    required String userId,
    required String routeId,
  }) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_routes)
        .doc(routeId)
        .collection(_locations)
        .orderBy('timestamp')
        .get();

    return snapshot.docs
        .map((doc) => RouteLocationModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Stream Live Locations
  static Stream<List<RouteLocationModel>> streamLocations({
    required String userId,
    required String routeId,
  }) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_routes)
        .doc(routeId)
        .collection(_locations)
        .orderBy('timestamp')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => RouteLocationModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Delete Location
  static Future<void> deleteLocation({
    required String userId,
    required String routeId,
    required String locationId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_routes)
        .doc(routeId)
        .collection(_locations)
        .doc(locationId)
        .delete();
  }
}

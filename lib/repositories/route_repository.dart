import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/route_model.dart';
import '../services/firebase_service.dart';

class RouteRepository {
  RouteRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "route_tracking";

  /// Create Route
  static Future<void> createRoute({
    required String userId,
    required RouteModel route,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(route.routeId)
        .set(route.toMap());
  }

  /// Get One Route
  static Future<RouteModel?> getRoute({
    required String userId,
    required String routeId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(routeId)
        .get();

    if (!doc.exists) return null;

    return RouteModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Routes
  static Future<List<RouteModel>> getAllRoutes(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('startedAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => RouteModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Route
  static Future<void> updateRoute({
    required String userId,
    required RouteModel route,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(route.routeId)
        .update(route.toMap());
  }

  /// Delete Route
  static Future<void> deleteRoute({
    required String userId,
    required String routeId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(routeId)
        .delete();
  }

  /// Stream Routes
  static Stream<List<RouteModel>> streamRoutes(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('startedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => RouteModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

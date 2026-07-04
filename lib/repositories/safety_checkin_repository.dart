import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/safety_checkin_model.dart';
import '../services/firebase_service.dart';

class SafetyCheckInRepository {
  SafetyCheckInRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "safety_checkins";

  /// Create Check-in
  static Future<void> createCheckIn({
    required String userId,
    required SafetyCheckInModel checkIn,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(checkIn.checkInId)
        .set(checkIn.toMap());
  }

  /// Get One Check-in
  static Future<SafetyCheckInModel?> getCheckIn({
    required String userId,
    required String checkInId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(checkInId)
        .get();

    if (!doc.exists) return null;

    return SafetyCheckInModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Check-ins
  static Future<List<SafetyCheckInModel>> getAllCheckIns(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('timestamp', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => SafetyCheckInModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Check-in
  static Future<void> updateCheckIn({
    required String userId,
    required SafetyCheckInModel checkIn,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(checkIn.checkInId)
        .update(checkIn.toMap());
  }

  /// Delete Check-in
  static Future<void> deleteCheckIn({
    required String userId,
    required String checkInId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(checkInId)
        .delete();
  }

  /// Stream Check-ins
  static Stream<List<SafetyCheckInModel>> streamCheckIns(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SafetyCheckInModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/sos_model.dart';
import '../services/firebase_service.dart';

class SosRepository {
  SosRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "sos_history";

  /// Create SOS
  static Future<void> createSOS({
    required String userId,
    required SosModel sos,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(sos.sosId)
        .set(sos.toMap());
    print("sos uploaded");
  }

  /// Get One SOS
  static Future<SosModel?> getSOS({
    required String userId,
    required String sosId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(sosId)
        .get();

    if (!doc.exists) return null;

    return SosModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All SOS Records
  static Future<List<SosModel>> getAllSOS(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => SosModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update SOS
  static Future<void> updateSOS({
    required String userId,
    required SosModel sos,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(sos.sosId)
        .update(sos.toMap());
  }

  /// Delete SOS
  static Future<void> deleteSOS({
    required String userId,
    required String sosId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(sosId)
        .delete();
  }

  /// Stream SOS History
  static Stream<List<SosModel>> streamSOS(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SosModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

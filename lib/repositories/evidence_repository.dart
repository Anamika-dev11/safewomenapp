import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/evidence_model.dart';
import '../services/firebase_service.dart';

class EvidenceRepository {
  EvidenceRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "evidence_vault";

  /// Upload Evidence
  static Future<void> uploadEvidence({
    required String userId,
    required EvidenceModel evidence,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(evidence.evidenceId)
        .set(evidence.toMap());
  }

  /// Get One Evidence
  static Future<EvidenceModel?> getEvidence({
    required String userId,
    required String evidenceId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(evidenceId)
        .get();

    if (!doc.exists) return null;

    return EvidenceModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Evidence
  static Future<List<EvidenceModel>> getAllEvidence(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('uploadedAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => EvidenceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Evidence
  static Future<void> updateEvidence({
    required String userId,
    required EvidenceModel evidence,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(evidence.evidenceId)
        .update(evidence.toMap());
  }

  /// Delete Evidence
  static Future<void> deleteEvidence({
    required String userId,
    required String evidenceId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(evidenceId)
        .delete();
  }

  /// Stream Evidence
  static Stream<List<EvidenceModel>> streamEvidence(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('uploadedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => EvidenceModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

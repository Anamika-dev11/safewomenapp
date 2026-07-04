import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/legal_resource_model.dart';
import '../services/firebase_service.dart';

class LegalResourceRepository {
  LegalResourceRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "legal_resources";

  /// Create Resource
  static Future<void> createResource(LegalResourceModel resource) async {
    await _db
        .collection(collection)
        .doc(resource.resourceId)
        .set(resource.toMap());
  }

  /// Get One Resource
  static Future<LegalResourceModel?> getResource(String resourceId) async {
    final doc = await _db.collection(collection).doc(resourceId).get();

    if (!doc.exists) return null;

    return LegalResourceModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Active Resources
  static Future<List<LegalResourceModel>> getAllResources() async {
    final snapshot = await _db
        .collection(collection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => LegalResourceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Resource
  static Future<void> updateResource(LegalResourceModel resource) async {
    await _db
        .collection(collection)
        .doc(resource.resourceId)
        .update(resource.toMap());
  }

  /// Increase View Count
  static Future<void> increaseViewCount(String resourceId) async {
    await _db.collection(collection).doc(resourceId).update({
      "viewCount": FieldValue.increment(1),
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  /// Delete Resource
  static Future<void> deleteResource(String resourceId) async {
    await _db.collection(collection).doc(resourceId).delete();
  }

  /// Stream Resources
  static Stream<List<LegalResourceModel>> streamResources() {
    return _db
        .collection(collection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => LegalResourceModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

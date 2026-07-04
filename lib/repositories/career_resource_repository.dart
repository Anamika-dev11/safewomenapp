import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/career_resource_model.dart';
import '../services/firebase_service.dart';

class CareerResourceRepository {
  CareerResourceRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "career_resources";

  /// Create Resource
  static Future<void> createResource(CareerResourceModel resource) async {
    await _db
        .collection(collection)
        .doc(resource.resourceId)
        .set(resource.toMap());
  }

  /// Get One Resource
  static Future<CareerResourceModel?> getResource(String resourceId) async {
    final doc = await _db.collection(collection).doc(resourceId).get();

    if (!doc.exists) return null;

    return CareerResourceModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Active Resources
  static Future<List<CareerResourceModel>> getAllResources() async {
    final snapshot = await _db
        .collection(collection)
        .where("isActive", isEqualTo: true)
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs
        .map((doc) => CareerResourceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Get Featured Resources
  static Future<List<CareerResourceModel>> getFeaturedResources() async {
    final snapshot = await _db
        .collection(collection)
        .where("isFeatured", isEqualTo: true)
        .where("isActive", isEqualTo: true)
        .get();

    return snapshot.docs
        .map((doc) => CareerResourceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Get Resources By Category
  static Future<List<CareerResourceModel>> getResourcesByCategory(
    String category,
  ) async {
    final snapshot = await _db
        .collection(collection)
        .where("category", isEqualTo: category)
        .where("isActive", isEqualTo: true)
        .get();

    return snapshot.docs
        .map((doc) => CareerResourceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Resource
  static Future<void> updateResource(CareerResourceModel resource) async {
    await _db
        .collection(collection)
        .doc(resource.resourceId)
        .update(resource.toMap());
  }

  /// Delete Resource
  static Future<void> deleteResource(String resourceId) async {
    await _db.collection(collection).doc(resourceId).delete();
  }

  /// Stream Resources
  static Stream<List<CareerResourceModel>> streamResources() {
    return _db
        .collection(collection)
        .where("isActive", isEqualTo: true)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CareerResourceModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

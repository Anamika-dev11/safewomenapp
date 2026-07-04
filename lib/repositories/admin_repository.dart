import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/admin_model.dart';
import '../services/firebase_service.dart';

class AdminRepository {
  final FirebaseFirestore _firestore = FirebaseService.firestore;

  static const String collection = 'admins';

  /// Create Admin
  Future<void> create(AdminModel admin) async {
    await _firestore
        .collection(collection)
        .doc(admin.adminId)
        .set(admin.toMap());
  }

  /// Get Single Admin
  Future<AdminModel?> getById(String adminId) async {
    final doc = await _firestore.collection(collection).doc(adminId).get();

    if (!doc.exists) return null;

    return AdminModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Admins
  Future<List<AdminModel>> getAll() async {
    final snapshot = await _firestore.collection(collection).get();

    return snapshot.docs
        .map((e) => AdminModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Update Admin
  Future<void> update(AdminModel admin) async {
    await _firestore
        .collection(collection)
        .doc(admin.adminId)
        .update(admin.toMap());
  }

  /// Delete Admin
  Future<void> delete(String adminId) async {
    await _firestore.collection(collection).doc(adminId).delete();
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';
import '../services/firebase_service.dart';

class UserRepository {
  UserRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "users";

  /// Create User
  static Future<void> createUser(UserModel user) async {
    await _db.collection(collection).doc(user.uid).set(user.toMap());
  }

  /// Get User
  static Future<UserModel?> getUser(String uid) async {
    final doc = await _db.collection(collection).doc(uid).get();

    if (!doc.exists) return null;

    return UserModel.fromMap(doc.data()!, doc.id);
  }

  /// Update User
  static Future<void> updateUser(UserModel user) async {
    await _db.collection(collection).doc(user.uid).update(user.toMap());
  }

  /// Delete User
  static Future<void> deleteUser(String uid) async {
    await _db.collection(collection).doc(uid).delete();
  }

  /// Get All Users
  static Future<List<UserModel>> getAllUsers() async {
    final snapshot = await _db.collection(collection).get();

    return snapshot.docs
        .map((doc) => UserModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Stream Users
  static Stream<List<UserModel>> streamUsers() {
    return _db
        .collection(collection)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => UserModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

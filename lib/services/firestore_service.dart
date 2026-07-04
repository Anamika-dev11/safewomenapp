import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_service.dart';

class FirestoreService {
  FirestoreService._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  /// Create or overwrite a document
  static Future<void> setDocument({
    required String collectionPath,
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    await _db.collection(collectionPath).doc(documentId).set(data);
  }

  /// Create or update specific fields
  static Future<void> updateDocument({
    required String collectionPath,
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    await _db.collection(collectionPath).doc(documentId).update(data);
  }

  /// Read one document
  static Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collectionPath,
    required String documentId,
  }) async {
    return await _db.collection(collectionPath).doc(documentId).get();
  }

  /// Read all documents
  static Future<QuerySnapshot<Map<String, dynamic>>> getCollection({
    required String collectionPath,
  }) async {
    return await _db.collection(collectionPath).get();
  }

  /// Delete document
  static Future<void> deleteDocument({
    required String collectionPath,
    required String documentId,
  }) async {
    await _db.collection(collectionPath).doc(documentId).delete();
  }

  /// Check document exists
  static Future<bool> documentExists({
    required String collectionPath,
    required String documentId,
  }) async {
    final doc = await _db.collection(collectionPath).doc(documentId).get();

    return doc.exists;
  }
}

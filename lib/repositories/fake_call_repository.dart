import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/fake_call_model.dart';
import '../services/firebase_service.dart';

class FakeCallRepository {
  FakeCallRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "fake_calls";

  /// Create Fake Call
  static Future<void> createFakeCall({
    required String userId,
    required FakeCallModel fakeCall,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(fakeCall.callId)
        .set(fakeCall.toMap());
  }

  /// Get One Fake Call
  static Future<FakeCallModel?> getFakeCall({
    required String userId,
    required String callId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(callId)
        .get();

    if (!doc.exists) return null;

    return FakeCallModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Fake Calls
  static Future<List<FakeCallModel>> getAllFakeCalls(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => FakeCallModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Fake Call
  static Future<void> updateFakeCall({
    required String userId,
    required FakeCallModel fakeCall,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(fakeCall.callId)
        .update(fakeCall.toMap());
  }

  /// Update Status
  static Future<void> updateStatus({
    required String userId,
    required String callId,
    required String status,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(callId)
        .update({"status": status});
  }

  /// Delete Fake Call
  static Future<void> deleteFakeCall({
    required String userId,
    required String callId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(callId)
        .delete();
  }

  /// Stream Fake Calls
  static Stream<List<FakeCallModel>> streamFakeCalls(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => FakeCallModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

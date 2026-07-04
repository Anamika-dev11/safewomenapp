import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/volunteer_model.dart';
import '../services/firebase_service.dart';

class VolunteerRepository {
  final FirebaseFirestore _firestore = FirebaseService.firestore;

  static const String collection = 'volunteers';

  /// Create Volunteer
  Future<void> create(VolunteerModel volunteer) async {
    await _firestore
        .collection(collection)
        .doc(volunteer.userId)
        .set(volunteer.toMap());
  }

  /// Get Volunteer by User ID
  Future<VolunteerModel?> getById(String userId) async {
    final doc = await _firestore.collection(collection).doc(userId).get();

    if (!doc.exists) return null;

    return VolunteerModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Volunteers
  Future<List<VolunteerModel>> getAll() async {
    final snapshot = await _firestore.collection(collection).get();

    return snapshot.docs
        .map((e) => VolunteerModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Update Volunteer
  Future<void> update(VolunteerModel volunteer) async {
    await _firestore
        .collection(collection)
        .doc(volunteer.userId)
        .update(volunteer.toMap());
  }

  /// Delete Volunteer
  Future<void> delete(String userId) async {
    await _firestore.collection(collection).doc(userId).delete();
  }
}

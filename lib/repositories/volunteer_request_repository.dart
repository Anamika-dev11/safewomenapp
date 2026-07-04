import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/volunteer_request_model.dart';

class VolunteerRequestRepository {
  VolunteerRequestRepository._();

  static final VolunteerRequestRepository instance =
      VolunteerRequestRepository._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String collection = 'volunteer_requests';

  /// Create
  Future<void> createVolunteerRequest(VolunteerRequestModel request) async {
    await _db
        .collection(collection)
        .doc(request.requestId)
        .set(request.toMap());
  }

  /// Get by Id
  Future<VolunteerRequestModel?> getVolunteerRequest(String requestId) async {
    final snapshot = await _db.collection(collection).doc(requestId).get();

    if (!snapshot.exists) return null;

    return VolunteerRequestModel.fromMap(snapshot.data()!, snapshot.id);
  }

  /// Get All
  Future<List<VolunteerRequestModel>> getAllVolunteerRequests() async {
    final snapshot = await _db.collection(collection).get();

    return snapshot.docs
        .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Get Pending Requests
  Future<List<VolunteerRequestModel>> getPendingVolunteerRequests() async {
    final snapshot = await _db
        .collection(collection)
        .where('status', isEqualTo: 'Pending')
        .get();

    return snapshot.docs
        .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Get By Requester
  Future<List<VolunteerRequestModel>> getRequesterRequests(
    String requesterId,
  ) async {
    final snapshot = await _db
        .collection(collection)
        .where('requesterId', isEqualTo: requesterId)
        .get();

    return snapshot.docs
        .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Get By Volunteer
  Future<List<VolunteerRequestModel>> getVolunteerRequests(
    String volunteerId,
  ) async {
    final snapshot = await _db
        .collection(collection)
        .where('volunteerId', isEqualTo: volunteerId)
        .get();

    return snapshot.docs
        .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
        .toList();
  }

  /// Update
  Future<void> updateVolunteerRequest(VolunteerRequestModel request) async {
    await _db
        .collection(collection)
        .doc(request.requestId)
        .update(request.toMap());
  }

  /// Delete
  Future<void> deleteVolunteerRequest(String requestId) async {
    await _db.collection(collection).doc(requestId).delete();
  }

  /// Stream All
  Stream<List<VolunteerRequestModel>> streamVolunteerRequests() {
    return _db
        .collection(collection)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
              .toList(),
        );
  }

  /// Stream Pending
  Stream<List<VolunteerRequestModel>> streamPendingVolunteerRequests() {
    return _db
        .collection(collection)
        .where('status', isEqualTo: 'Pending')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((e) => VolunteerRequestModel.fromMap(e.data(), e.id))
              .toList(),
        );
  }
}

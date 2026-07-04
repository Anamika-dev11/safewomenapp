import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/trusted_contact_model.dart';
import '../services/firebase_service.dart';

class TrustedContactRepository {
  TrustedContactRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _contacts = "emergency_contacts";

  /// Create Contact
  static Future<void> createContact({
    required String userId,
    required TrustedContactModel contact,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .doc(contact.contactId)
        .set(contact.toMap());
  }

  /// Get One Contact
  static Future<TrustedContactModel?> getContact({
    required String userId,
    required String contactId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .doc(contactId)
        .get();

    if (!doc.exists) return null;

    return TrustedContactModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Contacts
  static Future<List<TrustedContactModel>> getContacts(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .orderBy('priority')
        .get();

    return snapshot.docs
        .map((doc) => TrustedContactModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Contact
  static Future<void> updateContact({
    required String userId,
    required TrustedContactModel contact,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .doc(contact.contactId)
        .update(contact.toMap());
  }

  /// Delete Contact
  static Future<void> deleteContact({
    required String userId,
    required String contactId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .doc(contactId)
        .delete();
  }

  /// Stream Contacts
  static Stream<List<TrustedContactModel>> streamContacts(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_contacts)
        .orderBy('priority')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => TrustedContactModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

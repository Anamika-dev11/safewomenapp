import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/analytics_model.dart';
import '../services/firebase_service.dart';

class AnalyticsRepository {
  final FirebaseFirestore _firestore = FirebaseService.firestore;

  static const String collection = 'analytics';
  static const String document = 'dashboard';

  /// Create / Update analytics
  Future<void> save(AnalyticsModel analytics) async {
    await _firestore
        .collection(collection)
        .doc(document)
        .set(analytics.toMap());
  }

  /// Get analytics
  Future<AnalyticsModel?> getAnalytics() async {
    final doc = await _firestore.collection(collection).doc(document).get();

    if (!doc.exists) return null;

    return AnalyticsModel.fromMap(doc.data()!);
  }

  /// Update selected fields
  Future<void> update(Map<String, dynamic> data) async {
    await _firestore.collection(collection).doc(document).update(data);
  }

  /// Delete analytics document
  Future<void> delete() async {
    await _firestore.collection(collection).doc(document).delete();
  }
}

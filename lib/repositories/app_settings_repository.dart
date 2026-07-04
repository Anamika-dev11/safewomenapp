import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_settings_model.dart';
import '../services/firebase_service.dart';

class AppSettingsRepository {
  final FirebaseFirestore _firestore = FirebaseService.firestore;

  static const String collection = 'app_settings';
  static const String document = 'config';

  /// Create / Update
  Future<void> save(AppSettingsModel settings) async {
    await _firestore.collection(collection).doc(document).set(settings.toMap());
  }

  /// Read
  Future<AppSettingsModel?> getSettings() async {
    final doc = await _firestore.collection(collection).doc(document).get();

    if (!doc.exists) return null;

    return AppSettingsModel.fromMap(doc.data()!);
  }

  /// Update
  Future<void> update(Map<String, dynamic> data) async {
    await _firestore.collection(collection).doc(document).update(data);
  }

  /// Delete
  Future<void> delete() async {
    await _firestore.collection(collection).doc(document).delete();
  }
}

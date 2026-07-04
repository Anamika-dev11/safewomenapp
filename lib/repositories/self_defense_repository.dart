import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/self_defense_model.dart';
import '../services/firebase_service.dart';

class SelfDefenseRepository {
  SelfDefenseRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "self_defense";

  /// Create Lesson
  static Future<void> createLesson(SelfDefenseModel lesson) async {
    await _db.collection(collection).doc(lesson.lessonId).set(lesson.toMap());
  }

  /// Get One Lesson
  static Future<SelfDefenseModel?> getLesson(String lessonId) async {
    final doc = await _db.collection(collection).doc(lessonId).get();

    if (!doc.exists) return null;

    return SelfDefenseModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Lessons
  static Future<List<SelfDefenseModel>> getAllLessons() async {
    final snapshot = await _db
        .collection(collection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => SelfDefenseModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Lesson
  static Future<void> updateLesson(SelfDefenseModel lesson) async {
    await _db
        .collection(collection)
        .doc(lesson.lessonId)
        .update(lesson.toMap());
  }

  /// Delete Lesson
  static Future<void> deleteLesson(String lessonId) async {
    await _db.collection(collection).doc(lessonId).delete();
  }

  /// Stream Lessons
  static Stream<List<SelfDefenseModel>> streamLessons() {
    return _db
        .collection(collection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SelfDefenseModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

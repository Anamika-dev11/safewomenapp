import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/notification_model.dart';
import '../services/firebase_service.dart';

class NotificationRepository {
  NotificationRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _users = "users";
  static const String _collection = "notifications";

  /// Create Notification
  static Future<void> createNotification({
    required String userId,
    required NotificationModel notification,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(notification.notificationId)
        .set(notification.toMap());
  }

  /// Get One Notification
  static Future<NotificationModel?> getNotification({
    required String userId,
    required String notificationId,
  }) async {
    final doc = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(notificationId)
        .get();

    if (!doc.exists) return null;

    return NotificationModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Notifications
  static Future<List<NotificationModel>> getNotifications(String userId) async {
    final snapshot = await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => NotificationModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Notification
  static Future<void> updateNotification({
    required String userId,
    required NotificationModel notification,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(notification.notificationId)
        .update(notification.toMap());
  }

  /// Mark as Read
  static Future<void> markAsRead({
    required String userId,
    required String notificationId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(notificationId)
        .update({"isRead": true});
  }

  /// Delete Notification
  static Future<void> deleteNotification({
    required String userId,
    required String notificationId,
  }) async {
    await _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .doc(notificationId)
        .delete();
  }

  /// Stream Notifications
  static Stream<List<NotificationModel>> streamNotifications(String userId) {
    return _db
        .collection(_users)
        .doc(userId)
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => NotificationModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

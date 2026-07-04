import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/comment_model.dart';
import '../services/firebase_service.dart';

class CommentRepository {
  CommentRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String _posts = "community_posts";
  static const String _comments = "comments";

  /// Add Comment
  static Future<void> addComment({
    required String postId,
    required CommentModel comment,
  }) async {
    await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .doc(comment.commentId)
        .set(comment.toMap());

    /// Increase comments count
    await _db.collection(_posts).doc(postId).update({
      "commentsCount": FieldValue.increment(1),
    });
  }

  /// Get One Comment
  static Future<CommentModel?> getComment({
    required String postId,
    required String commentId,
  }) async {
    final doc = await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .doc(commentId)
        .get();

    if (!doc.exists) return null;

    return CommentModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Comments
  static Future<List<CommentModel>> getComments(String postId) async {
    final snapshot = await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .where("isDeleted", isEqualTo: false)
        .orderBy("createdAt")
        .get();

    return snapshot.docs
        .map((doc) => CommentModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Comment
  static Future<void> updateComment({
    required String postId,
    required CommentModel comment,
  }) async {
    await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .doc(comment.commentId)
        .update(comment.toMap());
  }

  /// Like Comment
  static Future<void> likeComment({
    required String postId,
    required String commentId,
  }) async {
    await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .doc(commentId)
        .update({"likesCount": FieldValue.increment(1)});
  }

  /// Soft Delete Comment
  static Future<void> deleteComment({
    required String postId,
    required String commentId,
  }) async {
    await _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .doc(commentId)
        .update({"isDeleted": true});

    /// Decrease comments count
    await _db.collection(_posts).doc(postId).update({
      "commentsCount": FieldValue.increment(-1),
    });
  }

  /// Stream Comments
  static Stream<List<CommentModel>> streamComments(String postId) {
    return _db
        .collection(_posts)
        .doc(postId)
        .collection(_comments)
        .where("isDeleted", isEqualTo: false)
        .orderBy("createdAt")
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CommentModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

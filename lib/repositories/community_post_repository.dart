import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/community_post_model.dart';
import '../services/firebase_service.dart';

class CommunityPostRepository {
  CommunityPostRepository._();

  static final FirebaseFirestore _db = FirebaseService.firestore;

  static const String collection = "community_posts";

  /// Create Post
  static Future<void> createPost(CommunityPostModel post) async {
    await _db.collection(collection).doc(post.postId).set(post.toMap());
  }

  /// Get One Post
  static Future<CommunityPostModel?> getPost(String postId) async {
    final doc = await _db.collection(collection).doc(postId).get();

    if (!doc.exists) return null;

    return CommunityPostModel.fromMap(doc.data()!, doc.id);
  }

  /// Get All Posts
  static Future<List<CommunityPostModel>> getAllPosts() async {
    final snapshot = await _db
        .collection(collection)
        .where("isDeleted", isEqualTo: false)
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs
        .map((doc) => CommunityPostModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Get Posts By User
  static Future<List<CommunityPostModel>> getPostsByUser(String userId) async {
    final snapshot = await _db
        .collection(collection)
        .where("userId", isEqualTo: userId)
        .where("isDeleted", isEqualTo: false)
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs
        .map((doc) => CommunityPostModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// Update Post
  static Future<void> updatePost(CommunityPostModel post) async {
    await _db.collection(collection).doc(post.postId).update(post.toMap());
  }

  /// Delete Post (Soft Delete)
  static Future<void> deletePost(String postId) async {
    await _db.collection(collection).doc(postId).update({"isDeleted": true});
  }

  /// Increase Likes
  static Future<void> likePost(String postId) async {
    await _db.collection(collection).doc(postId).update({
      "likesCount": FieldValue.increment(1),
    });
  }

  /// Increase Saves
  static Future<void> savePost(String postId) async {
    await _db.collection(collection).doc(postId).update({
      "savesCount": FieldValue.increment(1),
    });
  }

  /// Increase Reports
  static Future<void> reportPost(String postId) async {
    await _db.collection(collection).doc(postId).update({
      "reportsCount": FieldValue.increment(1),
    });
  }

  /// Stream Posts
  static Stream<List<CommunityPostModel>> streamPosts() {
    return _db
        .collection(collection)
        .where("isDeleted", isEqualTo: false)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CommunityPostModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String commentId;
  final String postId;
  final String userId;

  final bool isAnonymous;

  final String comment;

  final int likesCount;

  final bool isEdited;
  final bool isDeleted;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CommentModel({
    required this.commentId,
    required this.postId,
    required this.userId,
    required this.isAnonymous,
    required this.comment,
    required this.likesCount,
    required this.isEdited,
    required this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });

  /// Empty Model
  factory CommentModel.empty() {
    return const CommentModel(
      commentId: '',
      postId: '',
      userId: '',
      isAnonymous: false,
      comment: '',
      likesCount: 0,
      isEdited: false,
      isDeleted: false,
      createdAt: null,
      updatedAt: null,
    );
  }

  /// Firestore -> Model
  factory CommentModel.fromMap(Map<String, dynamic> map, String documentId) {
    return CommentModel(
      commentId: documentId,
      postId: map['postId'] ?? '',
      userId: map['userId'] ?? '',
      isAnonymous: map['isAnonymous'] ?? false,
      comment: map['comment'] ?? '',
      likesCount: map['likesCount'] ?? 0,
      isEdited: map['isEdited'] ?? false,
      isDeleted: map['isDeleted'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'postId': postId,
      'userId': userId,
      'isAnonymous': isAnonymous,
      'comment': comment,
      'likesCount': likesCount,
      'isEdited': isEdited,
      'isDeleted': isDeleted,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  /// CopyWith
  CommentModel copyWith({
    String? commentId,
    String? postId,
    String? userId,
    bool? isAnonymous,
    String? comment,
    int? likesCount,
    bool? isEdited,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CommentModel(
      commentId: commentId ?? this.commentId,
      postId: postId ?? this.postId,
      userId: userId ?? this.userId,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      comment: comment ?? this.comment,
      likesCount: likesCount ?? this.likesCount,
      isEdited: isEdited ?? this.isEdited,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return '''
CommentModel(
  commentId: $commentId,
  postId: $postId,
  userId: $userId,
  comment: $comment
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommentModel &&
          runtimeType == other.runtimeType &&
          commentId == other.commentId;

  @override
  int get hashCode => commentId.hashCode;
}

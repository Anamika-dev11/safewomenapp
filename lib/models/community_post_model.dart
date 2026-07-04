import 'package:cloud_firestore/cloud_firestore.dart';

class CommunityPostModel {
  final String postId;
  final String userId;

  final bool isAnonymous;

  final String title;
  final String content;

  final String category;
  // Safety, Career, Education, Entrepreneurship, Mental Health

  final List<String> imageUrls;

  final int likesCount;
  final int commentsCount;
  final int savesCount;
  final int reportsCount;

  final bool isEdited;
  final bool isDeleted;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CommunityPostModel({
    required this.postId,
    required this.userId,
    required this.isAnonymous,
    required this.title,
    required this.content,
    required this.category,
    required this.imageUrls,
    required this.likesCount,
    required this.commentsCount,
    required this.savesCount,
    required this.reportsCount,
    required this.isEdited,
    required this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });

  /// Empty Model
  factory CommunityPostModel.empty() {
    return const CommunityPostModel(
      postId: '',
      userId: '',
      isAnonymous: false,
      title: '',
      content: '',
      category: 'Safety',
      imageUrls: [],
      likesCount: 0,
      commentsCount: 0,
      savesCount: 0,
      reportsCount: 0,
      isEdited: false,
      isDeleted: false,
      createdAt: null,
      updatedAt: null,
    );
  }

  /// Firestore -> Model
  factory CommunityPostModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return CommunityPostModel(
      postId: documentId,
      userId: map['userId'] ?? '',
      isAnonymous: map['isAnonymous'] ?? false,
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      category: map['category'] ?? 'Safety',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      likesCount: map['likesCount'] ?? 0,
      commentsCount: map['commentsCount'] ?? 0,
      savesCount: map['savesCount'] ?? 0,
      reportsCount: map['reportsCount'] ?? 0,
      isEdited: map['isEdited'] ?? false,
      isDeleted: map['isDeleted'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'isAnonymous': isAnonymous,
      'title': title,
      'content': content,
      'category': category,
      'imageUrls': imageUrls,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'savesCount': savesCount,
      'reportsCount': reportsCount,
      'isEdited': isEdited,
      'isDeleted': isDeleted,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  /// CopyWith
  CommunityPostModel copyWith({
    String? postId,
    String? userId,
    bool? isAnonymous,
    String? title,
    String? content,
    String? category,
    List<String>? imageUrls,
    int? likesCount,
    int? commentsCount,
    int? savesCount,
    int? reportsCount,
    bool? isEdited,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CommunityPostModel(
      postId: postId ?? this.postId,
      userId: userId ?? this.userId,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      imageUrls: imageUrls ?? this.imageUrls,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      savesCount: savesCount ?? this.savesCount,
      reportsCount: reportsCount ?? this.reportsCount,
      isEdited: isEdited ?? this.isEdited,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return '''
CommunityPostModel(
  postId: $postId,
  title: $title,
  category: $category,
  likes: $likesCount,
  comments: $commentsCount
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityPostModel &&
          runtimeType == other.runtimeType &&
          postId == other.postId;

  @override
  int get hashCode => postId.hashCode;
}

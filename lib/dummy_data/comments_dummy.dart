import '../models/comment_model.dart';

class CommentsDummy {
  CommentsDummy._();

  static final List<CommentModel> comments = [
    CommentModel(
      commentId: "comment001",
      postId: "post001",
      userId: "user002",
      isAnonymous: false,
      comment: "Thank you for sharing this helpful safety tip.",
      likesCount: 4,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    CommentModel(
      commentId: "comment002",
      postId: "post001",
      userId: "user003",
      isAnonymous: true,
      comment: "I always enable live location while travelling.",
      likesCount: 7,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    CommentModel(
      commentId: "comment003",
      postId: "post001",
      userId: "user004",
      isAnonymous: false,
      comment: "This information is really useful.",
      likesCount: 2,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];
}

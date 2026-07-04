import '../models/community_post_model.dart';

class CommunityPostsDummy {
  CommunityPostsDummy._();

  static final List<CommunityPostModel> posts = [
    CommunityPostModel(
      postId: "post001",
      userId: "user001",
      isAnonymous: false,
      title: "Stay Safe While Traveling",
      content:
          "Always share your live location with trusted contacts when travelling at night.",
      category: "Safety",
      imageUrls: ["https://example.com/images/safety1.jpg"],
      likesCount: 25,
      commentsCount: 8,
      savesCount: 12,
      reportsCount: 0,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    CommunityPostModel(
      postId: "post002",
      userId: "user002",
      isAnonymous: true,
      title: "Scholarship Opportunity",
      content: "Women in STEM scholarship applications are now open.",
      category: "Education",
      imageUrls: [],
      likesCount: 41,
      commentsCount: 15,
      savesCount: 20,
      reportsCount: 0,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    CommunityPostModel(
      postId: "post003",
      userId: "user003",
      isAnonymous: false,
      title: "Self Defense Workshop",
      content: "Free self-defense workshop this Sunday at City Hall.",
      category: "Safety",
      imageUrls: ["https://example.com/images/workshop.jpg"],
      likesCount: 60,
      commentsCount: 19,
      savesCount: 28,
      reportsCount: 1,
      isEdited: false,
      isDeleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];
}

import 'package:cloud_firestore/cloud_firestore.dart';

class LegalResourceModel {
  final String resourceId;

  final String title;
  final String description;

  /// Women's Rights, Cybercrime, Workplace Rights,
  /// Domestic Violence, Complaint Procedure, Legal Helpline
  final String category;

  /// Complete legal article/content
  final String content;

  /// Official government/reference website
  final String referenceUrl;

  /// Show on home page
  final bool isFeatured;

  /// Admin can disable outdated resources
  final bool isActive;

  /// Number of times users viewed this resource
  final int viewCount;

  /// Search keywords
  final List<String> tags;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const LegalResourceModel({
    required this.resourceId,
    required this.title,
    required this.description,
    required this.category,
    required this.content,
    required this.referenceUrl,
    required this.isFeatured,
    required this.isActive,
    required this.viewCount,
    required this.tags,
    this.createdAt,
    this.updatedAt,
  });

  /// Empty Model
  factory LegalResourceModel.empty() {
    return const LegalResourceModel(
      resourceId: '',
      title: '',
      description: '',
      category: "Women's Rights",
      content: '',
      referenceUrl: '',
      isFeatured: false,
      isActive: true,
      viewCount: 0,
      tags: [],
      createdAt: null,
      updatedAt: null,
    );
  }

  /// Firestore -> Model
  factory LegalResourceModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return LegalResourceModel(
      resourceId: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? "Women's Rights",
      content: map['content'] ?? '',
      referenceUrl: map['referenceUrl'] ?? '',
      isFeatured: map['isFeatured'] ?? false,
      isActive: map['isActive'] ?? true,
      viewCount: map['viewCount'] ?? 0,
      tags: List<String>.from(map['tags'] ?? []),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'content': content,
      'referenceUrl': referenceUrl,
      'isFeatured': isFeatured,
      'isActive': isActive,
      'viewCount': viewCount,
      'tags': tags,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  /// CopyWith
  LegalResourceModel copyWith({
    String? resourceId,
    String? title,
    String? description,
    String? category,
    String? content,
    String? referenceUrl,
    bool? isFeatured,
    bool? isActive,
    int? viewCount,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LegalResourceModel(
      resourceId: resourceId ?? this.resourceId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      content: content ?? this.content,
      referenceUrl: referenceUrl ?? this.referenceUrl,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      viewCount: viewCount ?? this.viewCount,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return '''
LegalResourceModel(
  resourceId: $resourceId,
  title: $title,
  category: $category,
  featured: $isFeatured,
  active: $isActive,
  viewCount: $viewCount
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LegalResourceModel &&
          runtimeType == other.runtimeType &&
          resourceId == other.resourceId;

  @override
  int get hashCode => resourceId.hashCode;
}

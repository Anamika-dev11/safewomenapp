import 'package:cloud_firestore/cloud_firestore.dart';

class SelfDefenseModel {
  final String lessonId;

  final String title;
  final String description;

  final String level;
  // Beginner, Intermediate, Advanced

  final String category;
  // Basic Moves, Escape Techniques, Awareness, Emergency Response

  final String videoUrl;

  final List<String> imageUrls;

  final List<String> steps;

  final int duration;
  // Duration in minutes

  final bool isFeatured;

  final bool isActive;

  final DateTime? createdAt;

  const SelfDefenseModel({
    required this.lessonId,
    required this.title,
    required this.description,
    required this.level,
    required this.category,
    required this.videoUrl,
    required this.imageUrls,
    required this.steps,
    required this.duration,
    required this.isFeatured,
    required this.isActive,
    this.createdAt,
  });

  /// Empty Model
  factory SelfDefenseModel.empty() {
    return const SelfDefenseModel(
      lessonId: '',
      title: '',
      description: '',
      level: 'Beginner',
      category: 'Basic Moves',
      videoUrl: '',
      imageUrls: [],
      steps: [],
      duration: 0,
      isFeatured: false,
      isActive: true,
      createdAt: null,
    );
  }

  /// Firestore -> Model
  factory SelfDefenseModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return SelfDefenseModel(
      lessonId: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      level: map['level'] ?? 'Beginner',
      category: map['category'] ?? 'Basic Moves',
      videoUrl: map['videoUrl'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      steps: List<String>.from(map['steps'] ?? []),
      duration: map['duration'] ?? 0,
      isFeatured: map['isFeatured'] ?? false,
      isActive: map['isActive'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'level': level,
      'category': category,
      'videoUrl': videoUrl,
      'imageUrls': imageUrls,
      'steps': steps,
      'duration': duration,
      'isFeatured': isFeatured,
      'isActive': isActive,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  SelfDefenseModel copyWith({
    String? lessonId,
    String? title,
    String? description,
    String? level,
    String? category,
    String? videoUrl,
    List<String>? imageUrls,
    List<String>? steps,
    int? duration,
    bool? isFeatured,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return SelfDefenseModel(
      lessonId: lessonId ?? this.lessonId,
      title: title ?? this.title,
      description: description ?? this.description,
      level: level ?? this.level,
      category: category ?? this.category,
      videoUrl: videoUrl ?? this.videoUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      steps: steps ?? this.steps,
      duration: duration ?? this.duration,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return '''
SelfDefenseModel(
  lessonId: $lessonId,
  title: $title,
  level: $level,
  duration: $duration min
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelfDefenseModel &&
          runtimeType == other.runtimeType &&
          lessonId == other.lessonId;

  @override
  int get hashCode => lessonId.hashCode;
}

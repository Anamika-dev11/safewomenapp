import 'package:cloud_firestore/cloud_firestore.dart';

class CareerResourceModel {
  final String resourceId;
  final String title;
  final String description;

  final String category;
  // Scholarship, Internship, Job, Course, Government Job

  final String organization;
  final String eligibility;
  final String location;

  final String applyUrl;

  final DateTime? applicationDeadline;

  final bool isFeatured;
  final bool isActive;

  final DateTime? createdAt;

  const CareerResourceModel({
    required this.resourceId,
    required this.title,
    required this.description,
    required this.category,
    required this.organization,
    required this.eligibility,
    required this.location,
    required this.applyUrl,
    this.applicationDeadline,
    required this.isFeatured,
    required this.isActive,
    this.createdAt,
  });

  factory CareerResourceModel.empty() {
    return const CareerResourceModel(
      resourceId: '',
      title: '',
      description: '',
      category: 'Scholarship',
      organization: '',
      eligibility: '',
      location: '',
      applyUrl: '',
      applicationDeadline: null,
      isFeatured: false,
      isActive: true,
      createdAt: null,
    );
  }

  factory CareerResourceModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return CareerResourceModel(
      resourceId: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'Scholarship',
      organization: map['organization'] ?? '',
      eligibility: map['eligibility'] ?? '',
      location: map['location'] ?? '',
      applyUrl: map['applyUrl'] ?? '',
      applicationDeadline: (map['applicationDeadline'] as Timestamp?)?.toDate(),
      isFeatured: map['isFeatured'] ?? false,
      isActive: map['isActive'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'organization': organization,
      'eligibility': eligibility,
      'location': location,
      'applyUrl': applyUrl,
      'applicationDeadline': applicationDeadline != null
          ? Timestamp.fromDate(applicationDeadline!)
          : null,
      'isFeatured': isFeatured,
      'isActive': isActive,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  CareerResourceModel copyWith({
    String? resourceId,
    String? title,
    String? description,
    String? category,
    String? organization,
    String? eligibility,
    String? location,
    String? applyUrl,
    DateTime? applicationDeadline,
    bool? isFeatured,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CareerResourceModel(
      resourceId: resourceId ?? this.resourceId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      organization: organization ?? this.organization,
      eligibility: eligibility ?? this.eligibility,
      location: location ?? this.location,
      applyUrl: applyUrl ?? this.applyUrl,
      applicationDeadline: applicationDeadline ?? this.applicationDeadline,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

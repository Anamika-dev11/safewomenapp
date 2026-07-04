import '../models/career_resource_model.dart';

class CareerResourcesDummy {
  CareerResourcesDummy._();

  static final List<CareerResourceModel> resources = [
    CareerResourceModel(
      resourceId: "career001",
      title: "Google Women Techmakers Scholarship",
      description: "Scholarship for women pursuing Computer Science.",
      category: "Scholarship",
      organization: "Google",
      eligibility: "B.Tech / MCA Students",
      location: "India",
      applyUrl: "https://example.com/google-scholarship",
      applicationDeadline: DateTime(2026, 12, 31),
      isFeatured: true,
      isActive: true,
      createdAt: DateTime.now(),
    ),

    CareerResourceModel(
      resourceId: "career002",
      title: "Flutter Developer Internship",
      description: "6-month paid internship for Flutter developers.",
      category: "Internship",
      organization: "ABC Technologies",
      eligibility: "Flutter Knowledge Required",
      location: "Remote",
      applyUrl: "https://example.com/flutter-internship",
      applicationDeadline: DateTime(2026, 10, 15),
      isFeatured: false,
      isActive: true,
      createdAt: DateTime.now(),
    ),

    CareerResourceModel(
      resourceId: "career003",
      title: "Women Safety Officer",
      description: "Government recruitment for Women Safety Officers.",
      category: "Government Job",
      organization: "Government of India",
      eligibility: "Graduate",
      location: "India",
      applyUrl: "https://example.com/gov-job",
      applicationDeadline: DateTime(2026, 11, 30),
      isFeatured: true,
      isActive: true,
      createdAt: DateTime.now(),
    ),
  ];
}

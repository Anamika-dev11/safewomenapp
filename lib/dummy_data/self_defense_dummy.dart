import '../models/self_defense_model.dart';

class SelfDefenseDummy {
  SelfDefenseDummy._();

  static final List<SelfDefenseModel> lessons = [
    SelfDefenseModel(
      lessonId: "lesson001",
      title: "Basic Self Defense Stance",
      description: "Learn the correct standing posture to protect yourself.",
      level: "Beginner",
      category: "Basic Moves",
      videoUrl: "https://example.com/videos/basic_stance.mp4",
      imageUrls: [
        "https://example.com/images/stance1.jpg",
        "https://example.com/images/stance2.jpg",
      ],
      steps: [
        "Stand with feet shoulder-width apart.",
        "Keep your hands up.",
        "Stay balanced.",
      ],
      duration: 8,
      isFeatured: true,
      isActive: true,
      createdAt: DateTime.now(),
    ),

    SelfDefenseModel(
      lessonId: "lesson002",
      title: "Escaping Wrist Grab",
      description: "Simple techniques to escape when someone grabs your wrist.",
      level: "Beginner",
      category: "Escape Techniques",
      videoUrl: "https://example.com/videos/wrist_escape.mp4",
      imageUrls: ["https://example.com/images/wrist1.jpg"],
      steps: [
        "Stay calm.",
        "Rotate your wrist toward the attacker's thumb.",
        "Pull your hand back quickly.",
      ],
      duration: 10,
      isFeatured: true,
      isActive: true,
      createdAt: DateTime.now(),
    ),

    SelfDefenseModel(
      lessonId: "lesson003",
      title: "Situational Awareness",
      description: "Identify danger early and avoid risky situations.",
      level: "Intermediate",
      category: "Awareness",
      videoUrl: "https://example.com/videos/awareness.mp4",
      imageUrls: [],
      steps: [
        "Observe your surroundings.",
        "Avoid isolated places.",
        "Trust your instincts.",
      ],
      duration: 15,
      isFeatured: false,
      isActive: true,
      createdAt: DateTime.now(),
    ),
  ];
}

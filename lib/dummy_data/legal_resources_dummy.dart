import '../models/legal_resource_model.dart';

class LegalResourcesDummy {
  LegalResourcesDummy._();

  static final List<LegalResourceModel> resources = [
    LegalResourceModel(
      resourceId: "resource001",
      title: "Women's Rights in India",
      description: "Know your constitutional and legal rights as a woman.",
      category: "Women's Rights",
      content:
          "The Constitution of India guarantees equality before law, equal opportunity, and protection against discrimination. Women have rights related to education, employment, inheritance, and personal safety.",
      referenceUrl: "https://www.india.gov.in",
      isFeatured: true,
      isActive: true,
      viewCount: 125,
      tags: ["women", "rights", "constitution", "law"],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    LegalResourceModel(
      resourceId: "resource002",
      title: "Cyber Crime Reporting",
      description: "How to report cyber bullying and online harassment.",
      category: "Cybercrime",
      content:
          "Victims of cybercrime can file complaints through the National Cyber Crime Reporting Portal or contact local police.",
      referenceUrl: "https://cybercrime.gov.in",
      isFeatured: true,
      isActive: true,
      viewCount: 86,
      tags: ["cyber", "fraud", "online", "harassment"],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),

    LegalResourceModel(
      resourceId: "resource003",
      title: "Domestic Violence Act",
      description: "Protection available under Indian law.",
      category: "Domestic Violence",
      content:
          "The Protection of Women from Domestic Violence Act provides legal remedies and protection orders for women facing abuse.",
      referenceUrl: "https://wcd.gov.in",
      isFeatured: false,
      isActive: true,
      viewCount: 41,
      tags: ["domestic", "violence", "law", "protection"],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];
}

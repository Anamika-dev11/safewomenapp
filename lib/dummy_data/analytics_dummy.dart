import '../models/analytics_model.dart';

class AnalyticsDummy {
  static AnalyticsModel get data {
    return AnalyticsModel(
      totalUsers: 150,
      activeUsers: 138,

      totalSOS: 45,
      activeSOS: 2,

      incidentReports: 28,
      verifiedReports: 20,

      totalVolunteers: 55,
      activeVolunteers: 49,

      communityPosts: 120,
      totalComments: 340,

      totalSafeJourneys: 96,
      completedJourneys: 91,

      totalEvidenceFiles: 65,

      totalCareerResources: 35,

      totalLegalResources: 22,

      totalSelfDefenseLessons: 18,

      totalFakeCalls: 41,

      totalCheckIns: 480,

      totalNotificationsSent: 1420,

      emergencyResolved: 43,

      averageResponseTime: 3.7,

      lastUpdated: DateTime.now(),
    );
  }
}

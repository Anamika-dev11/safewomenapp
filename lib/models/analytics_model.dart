import 'package:cloud_firestore/cloud_firestore.dart';

class AnalyticsModel {
  final int totalUsers;
  final int activeUsers;

  final int totalSOS;
  final int activeSOS;
  final int incidentReports;
  final int verifiedReports;

  final int totalVolunteers;
  final int activeVolunteers;

  final int communityPosts;
  final int totalComments;

  final int totalSafeJourneys;
  final int completedJourneys;

  final int totalEvidenceFiles;

  final int totalCareerResources;

  final int totalLegalResources;

  final int totalSelfDefenseLessons;
  final int totalFakeCalls;
  final int totalCheckIns;
  final int totalNotificationsSent;
  final int emergencyResolved;
  final double averageResponseTime;

  final DateTime? lastUpdated;

  const AnalyticsModel({
    required this.totalUsers,
    required this.activeUsers,
    required this.totalSOS,
    required this.activeSOS,
    required this.incidentReports,
    required this.verifiedReports,
    required this.totalVolunteers,
    required this.activeVolunteers,
    required this.communityPosts,
    required this.totalComments,
    required this.totalSafeJourneys,
    required this.completedJourneys,
    required this.totalEvidenceFiles,
    required this.totalCareerResources,
    required this.totalLegalResources,
    required this.totalSelfDefenseLessons,
    required this.totalFakeCalls,
    required this.totalCheckIns,
    required this.totalNotificationsSent,
    required this.emergencyResolved,
    required this.averageResponseTime,
    this.lastUpdated,
  });

  /// Empty Model
  factory AnalyticsModel.empty() {
    return const AnalyticsModel(
      totalUsers: 0,
      activeUsers: 0,
      totalSOS: 0,
      activeSOS: 0,
      incidentReports: 0,
      verifiedReports: 0,
      totalVolunteers: 0,
      activeVolunteers: 0,
      communityPosts: 0,
      totalComments: 0,
      totalSafeJourneys: 0,
      completedJourneys: 0,
      totalEvidenceFiles: 0,
      totalCareerResources: 0,
      totalLegalResources: 0,
      totalSelfDefenseLessons: 0,
      totalFakeCalls: 0,
      totalCheckIns: 0,
      totalNotificationsSent: 0,
      emergencyResolved: 0,
      averageResponseTime: 0,
      lastUpdated: null,
    );
  }

  /// Firestore -> Model
  factory AnalyticsModel.fromMap(Map<String, dynamic> map) {
    return AnalyticsModel(
      totalUsers: map['totalUsers'] ?? 0,
      activeUsers: map['activeUsers'] ?? 0,
      totalSOS: map['totalSOS'] ?? 0,
      activeSOS: map['activeSOS'] ?? 0,
      incidentReports: map['incidentReports'] ?? 0,
      verifiedReports: map['verifiedReports'] ?? 0,
      totalVolunteers: map['totalVolunteers'] ?? 0,
      activeVolunteers: map['activeVolunteers'] ?? 0,
      communityPosts: map['communityPosts'] ?? 0,
      totalComments: map['totalComments'] ?? 0,
      totalSafeJourneys: map['totalSafeJourneys'] ?? 0,
      completedJourneys: map['completedJourneys'] ?? 0,
      totalEvidenceFiles: map['totalEvidenceFiles'] ?? 0,
      totalCareerResources: map['totalCareerResources'] ?? 0,
      totalLegalResources: map['totalLegalResources'] ?? 0,
      totalSelfDefenseLessons: map['totalSelfDefenseLessons'] ?? 0,
      totalFakeCalls: map['totalFakeCalls'] ?? 0,

      totalCheckIns: map['totalCheckIns'] ?? 0,

      totalNotificationsSent: map['totalNotificationsSent'] ?? 0,

      emergencyResolved: map['emergencyResolved'] ?? 0,

      averageResponseTime: (map['averageResponseTime'] ?? 0).toDouble(),
      lastUpdated: (map['lastUpdated'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'totalUsers': totalUsers,
      'activeUsers': activeUsers,
      'totalSOS': totalSOS,
      'activeSOS': activeSOS,
      'incidentReports': incidentReports,
      'verifiedReports': verifiedReports,
      'totalVolunteers': totalVolunteers,
      'activeVolunteers': activeVolunteers,
      'communityPosts': communityPosts,
      'totalComments': totalComments,
      'totalSafeJourneys': totalSafeJourneys,
      'completedJourneys': completedJourneys,
      'totalEvidenceFiles': totalEvidenceFiles,
      'totalCareerResources': totalCareerResources,
      'totalLegalResources': totalLegalResources,
      'totalSelfDefenseLessons': totalSelfDefenseLessons,
      'totalFakeCalls': totalFakeCalls,
      'totalCheckIns': totalCheckIns,
      'totalNotificationsSent': totalNotificationsSent,
      'emergencyResolved': emergencyResolved,
      'averageResponseTime': averageResponseTime,
      'lastUpdated': lastUpdated != null
          ? Timestamp.fromDate(lastUpdated!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  AnalyticsModel copyWith({
    int? totalUsers,
    int? activeUsers,
    int? totalSOS,
    int? activeSOS,
    int? incidentReports,
    int? verifiedReports,
    int? totalVolunteers,
    int? activeVolunteers,
    int? communityPosts,
    int? totalComments,
    int? totalSafeJourneys,
    int? completedJourneys,
    int? totalEvidenceFiles,
    int? totalCareerResources,
    int? totalLegalResources,
    int? totalSelfDefenseLessons,
    int? totalFakeCalls,
    int? totalCheckIns,
    int? totalNotificationsSent,
    int? emergencyResolved,
    double? averageResponseTime,
    DateTime? lastUpdated,
  }) {
    return AnalyticsModel(
      totalUsers: totalUsers ?? this.totalUsers,
      activeUsers: activeUsers ?? this.activeUsers,
      totalSOS: totalSOS ?? this.totalSOS,
      activeSOS: activeSOS ?? this.activeSOS,
      incidentReports: incidentReports ?? this.incidentReports,
      verifiedReports: verifiedReports ?? this.verifiedReports,
      totalVolunteers: totalVolunteers ?? this.totalVolunteers,
      activeVolunteers: activeVolunteers ?? this.activeVolunteers,
      communityPosts: communityPosts ?? this.communityPosts,
      totalComments: totalComments ?? this.totalComments,
      totalSafeJourneys: totalSafeJourneys ?? this.totalSafeJourneys,
      completedJourneys: completedJourneys ?? this.completedJourneys,
      totalEvidenceFiles: totalEvidenceFiles ?? this.totalEvidenceFiles,
      totalCareerResources: totalCareerResources ?? this.totalCareerResources,
      totalLegalResources: totalLegalResources ?? this.totalLegalResources,
      totalSelfDefenseLessons:
          totalSelfDefenseLessons ?? this.totalSelfDefenseLessons,
      totalFakeCalls: totalFakeCalls ?? this.totalFakeCalls,

      totalCheckIns: totalCheckIns ?? this.totalCheckIns,

      totalNotificationsSent:
          totalNotificationsSent ?? this.totalNotificationsSent,

      emergencyResolved: emergencyResolved ?? this.emergencyResolved,

      averageResponseTime: averageResponseTime ?? this.averageResponseTime,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  String toString() {
    return '''
AnalyticsModel(
  totalUsers: $totalUsers,
  activeUsers: $activeUsers,
  totalSOS: $totalSOS,
  emergencyResolved:$emergencyResolved,
  averageResponseTime:$averageResponseTime min,
  incidentReports: $incidentReports
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyticsModel &&
          runtimeType == other.runtimeType &&
          totalUsers == other.totalUsers &&
          activeUsers == other.activeUsers &&
          totalSOS == other.totalSOS;

  @override
  int get hashCode => Object.hash(totalUsers, activeUsers, totalSOS);
}

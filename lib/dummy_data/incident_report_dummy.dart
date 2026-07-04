import '../models/incident_report_model.dart';

class IncidentReportsDummy {
  IncidentReportsDummy._();

  static final List<IncidentReportModel> reports = [
    IncidentReportModel(
      reportId: "report001",
      userId: "user001",
      isAnonymous: false,
      incidentType: "Harassment",
      description: "A stranger repeatedly followed me near the bus stand.",
      latitude: 26.1445,
      longitude: 91.7362,
      address: "Paltan Bazaar, Guwahati",
      mediaUrls: ["https://example.com/images/report1.jpg"],
      status: "Pending",
      severity: 3,
      incidentDate: DateTime.now().subtract(const Duration(hours: 5)),
      createdAt: DateTime.now(),
    ),

    IncidentReportModel(
      reportId: "report002",
      userId: "user002",
      isAnonymous: true,
      incidentType: "Stalking",
      description: "Someone followed me while returning home.",
      latitude: 26.1700,
      longitude: 91.7600,
      address: "Ganeshguri, Guwahati",
      mediaUrls: [],
      status: "Verified",
      severity: 4,
      incidentDate: DateTime.now().subtract(const Duration(days: 1)),
      createdAt: DateTime.now(),
    ),

    IncidentReportModel(
      reportId: "report003",
      userId: "user003",
      isAnonymous: false,
      incidentType: "Unsafe Area",
      description: "Street lights are not working and the area feels unsafe.",
      latitude: 26.1805,
      longitude: 91.7720,
      address: "Six Mile, Guwahati",
      mediaUrls: [],
      status: "Resolved",
      severity: 2,
      incidentDate: DateTime.now().subtract(const Duration(days: 2)),
      createdAt: DateTime.now(),
    ),
  ];
}

import '../models/sos_model.dart';

class SosDummy {
  SosDummy._();

  static final List<SosModel> sosList = [
    SosModel(
      sosId: "sos001",
      triggerType: "Manual",
      latitude: 26.1445,
      longitude: 91.7362,
      emergencyMessage: "Emergency! Please help me.",
      audioUrl: "",
      videoUrl: "",
      status: "Resolved",
      resolvedBy: "Police",
      responseTime: 180,
      guardianResponses: {"Father": "Accepted", "Mother": "Accepted"},
      timestamp: DateTime.now(),
    ),

    SosModel(
      sosId: "sos002",
      triggerType: "Voice",
      latitude: 26.1500,
      longitude: 91.7400,
      emergencyMessage: "I am in danger.",
      audioUrl: "",
      videoUrl: "",
      status: "Active",
      resolvedBy: "",
      responseTime: 0,
      guardianResponses: {"Father": "Pending", "Mother": "Pending"},
      timestamp: DateTime.now(),
    ),

    SosModel(
      sosId: "sos003",
      triggerType: "Watch",
      latitude: 26.1388,
      longitude: 91.7305,
      emergencyMessage: "Watch SOS Triggered.",
      audioUrl: "",
      videoUrl: "",
      status: "Resolved",
      resolvedBy: "Volunteer",
      responseTime: 240,
      guardianResponses: {"Father": "Accepted", "Friend": "Accepted"},
      timestamp: DateTime.now(),
    ),
  ];
}

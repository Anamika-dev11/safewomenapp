import '../models/safety_checkin_model.dart';

class SafetyCheckInsDummy {
  SafetyCheckInsDummy._();

  static final List<SafetyCheckInModel> checkIns = [
    SafetyCheckInModel(
      checkInId: "checkin001",
      status: "Safe",
      latitude: 26.1445,
      longitude: 91.7362,
      message: "Reached college safely.",
      reminderSent: false,
      emergencyTriggered: false,
      timestamp: DateTime.now(),
    ),

    SafetyCheckInModel(
      checkInId: "checkin002",
      status: "Need Help",
      latitude: 26.1480,
      longitude: 91.7420,
      message: "Feeling unsafe. Please check on me.",
      reminderSent: true,
      emergencyTriggered: false,
      timestamp: DateTime.now(),
    ),

    SafetyCheckInModel(
      checkInId: "checkin003",
      status: "Missed",
      latitude: 26.1505,
      longitude: 91.7455,
      message: "User missed scheduled check-in.",
      reminderSent: true,
      emergencyTriggered: true,
      timestamp: DateTime.now(),
    ),
  ];
}

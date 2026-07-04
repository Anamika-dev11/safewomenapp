import '../models/notification_model.dart';

class NotificationsDummy {
  NotificationsDummy._();

  static final List<NotificationModel> notifications = [
    NotificationModel(
      notificationId: "notification001",
      title: "SOS Sent",
      message: "Your emergency alert has been sent successfully.",
      type: "sos",
      priority: "critical",
      isRead: false,
      action: "/sosHistory",
      senderId: "system",
      createdAt: DateTime.now(),
    ),

    NotificationModel(
      notificationId: "notification002",
      title: "Safety Check-In Reminder",
      message: "Please confirm that you are safe.",
      type: "reminder",
      priority: "high",
      isRead: false,
      action: "/checkin",
      senderId: "system",
      createdAt: DateTime.now(),
    ),

    NotificationModel(
      notificationId: "notification003",
      title: "Volunteer Accepted",
      message: "A nearby volunteer is heading to your location.",
      type: "volunteer",
      priority: "high",
      isRead: true,
      action: "/volunteerTracking",
      senderId: "volunteer001",
      createdAt: DateTime.now(),
    ),

    NotificationModel(
      notificationId: "notification004",
      title: "New Career Opportunity",
      message: "A new women internship has been posted.",
      type: "career",
      priority: "medium",
      isRead: false,
      action: "/careerResources",
      senderId: "admin001",
      createdAt: DateTime.now(),
    ),

    NotificationModel(
      notificationId: "notification005",
      title: "Community Update",
      message: "Someone replied to your community post.",
      type: "community",
      priority: "low",
      isRead: true,
      action: "/community",
      senderId: "user005",
      createdAt: DateTime.now(),
    ),
  ];
}

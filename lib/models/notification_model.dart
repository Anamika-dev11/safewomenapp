import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String notificationId;
  final String title;
  final String message;
  final String type;

  // sos, reminder, volunteer, route, career, community, system
  final String priority;

  // low, medium, high, critical
  final bool isRead;

  final String action;

  // Screen or route to open
  final String senderId;

  final DateTime? createdAt;

  const NotificationModel({
    required this.notificationId,
    required this.title,
    required this.message,
    required this.type,
    required this.priority,
    required this.isRead,
    required this.action,
    required this.senderId,
    this.createdAt,
  });

  /// Empty Model
  factory NotificationModel.empty() {
    return const NotificationModel(
      notificationId: '',
      title: '',
      message: '',
      type: 'system',
      priority: 'medium',
      isRead: false,
      action: '',
      senderId: '',
      createdAt: null,
    );
  }

  /// Firestore -> Model
  factory NotificationModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return NotificationModel(
      notificationId: documentId,
      title: map['title'] ?? '',
      message: map['message'] ?? '',
      type: map['type'] ?? 'system',
      priority: map['priority'] ?? 'medium',
      isRead: map['isRead'] ?? false,
      action: map['action'] ?? '',
      senderId: map['senderId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'message': message,
      'type': type,
      'priority': priority,
      'isRead': isRead,
      'action': action,
      'senderId': senderId,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  NotificationModel copyWith({
    String? notificationId,
    String? title,
    String? message,
    String? type,
    String? priority,
    bool? isRead,
    String? action,
    String? senderId,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      notificationId: notificationId ?? this.notificationId,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      isRead: isRead ?? this.isRead,
      action: action ?? this.action,
      senderId: senderId ?? this.senderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return '''
NotificationModel(
  notificationId: $notificationId,
  title: $title,
  type: $type,
  priority: $priority,
  isRead: $isRead
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationModel &&
          runtimeType == other.runtimeType &&
          notificationId == other.notificationId;

  @override
  int get hashCode => notificationId.hashCode;
}

import 'package:cloud_firestore/cloud_firestore.dart';

class FakeCallModel {
  final String callId;
  final String callerName;
  final String callerNumber;
  final String callerPhoto;

  final String ringtone;

  final DateTime? scheduledTime;

  final String status;
  // Scheduled, Triggered, Cancelled, Completed

  final bool isInstantCall;

  final DateTime? createdAt;

  const FakeCallModel({
    required this.callId,
    required this.callerName,
    required this.callerNumber,
    required this.callerPhoto,
    required this.ringtone,
    this.scheduledTime,
    required this.status,
    required this.isInstantCall,
    this.createdAt,
  });

  /// Empty Model
  factory FakeCallModel.empty() {
    return const FakeCallModel(
      callId: '',
      callerName: '',
      callerNumber: '',
      callerPhoto: '',
      ringtone: 'default',
      scheduledTime: null,
      status: 'Scheduled',
      isInstantCall: false,
      createdAt: null,
    );
  }

  /// Firestore -> Model
  factory FakeCallModel.fromMap(Map<String, dynamic> map, String documentId) {
    return FakeCallModel(
      callId: documentId,
      callerName: map['callerName'] ?? '',
      callerNumber: map['callerNumber'] ?? '',
      callerPhoto: map['callerPhoto'] ?? '',
      ringtone: map['ringtone'] ?? 'default',
      scheduledTime: (map['scheduledTime'] as Timestamp?)?.toDate(),
      status: map['status'] ?? 'Scheduled',
      isInstantCall: map['isInstantCall'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'callerName': callerName,
      'callerNumber': callerNumber,
      'callerPhoto': callerPhoto,
      'ringtone': ringtone,
      'scheduledTime': scheduledTime != null
          ? Timestamp.fromDate(scheduledTime!)
          : null,
      'status': status,
      'isInstantCall': isInstantCall,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  FakeCallModel copyWith({
    String? callId,
    String? callerName,
    String? callerNumber,
    String? callerPhoto,
    String? ringtone,
    DateTime? scheduledTime,
    String? status,
    bool? isInstantCall,
    DateTime? createdAt,
  }) {
    return FakeCallModel(
      callId: callId ?? this.callId,
      callerName: callerName ?? this.callerName,
      callerNumber: callerNumber ?? this.callerNumber,
      callerPhoto: callerPhoto ?? this.callerPhoto,
      ringtone: ringtone ?? this.ringtone,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      status: status ?? this.status,
      isInstantCall: isInstantCall ?? this.isInstantCall,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return '''
FakeCallModel(
  callId: $callId,
  callerName: $callerName,
  callerNumber: $callerNumber,
  status: $status,
  isInstantCall: $isInstantCall
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FakeCallModel &&
          runtimeType == other.runtimeType &&
          callId == other.callId;

  @override
  int get hashCode => callId.hashCode;
}

import '../models/fake_call_model.dart';

class FakeCallsDummy {
  FakeCallsDummy._();

  static final List<FakeCallModel> fakeCalls = [
    FakeCallModel(
      callId: "call001",
      callerName: "Mom",
      callerNumber: "+91 9876543210",
      callerPhoto: "https://example.com/images/mom.jpg",
      ringtone: "classic",
      scheduledTime: DateTime.now().add(const Duration(minutes: 5)),
      status: "Scheduled",
      isInstantCall: false,
      createdAt: DateTime.now(),
    ),

    FakeCallModel(
      callId: "call002",
      callerName: "Best Friend",
      callerNumber: "+91 9876543211",
      callerPhoto: "https://example.com/images/friend.jpg",
      ringtone: "default",
      scheduledTime: null,
      status: "Triggered",
      isInstantCall: true,
      createdAt: DateTime.now(),
    ),

    FakeCallModel(
      callId: "call003",
      callerName: "Office",
      callerNumber: "+91 9876543212",
      callerPhoto: "",
      ringtone: "office",
      scheduledTime: DateTime.now().subtract(const Duration(minutes: 10)),
      status: "Completed",
      isInstantCall: false,
      createdAt: DateTime.now(),
    ),
  ];
}

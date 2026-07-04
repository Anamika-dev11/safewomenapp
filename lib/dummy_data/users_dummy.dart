import '../models/user_model.dart';

class UsersDummy {
  static List<UserModel> users = [
    UserModel(
      uid: "user001",
      fullName: "Anamika Baishya",
      email: "anamika@gmail.com",
      phone: "9876543210",
      occupation: "Student",
      dateOfBirth: DateTime(2003, 5, 18),
      gender: "Female",
      language: "English",
      address: "Baihata Chariali",
      city: "Guwahati",
      profilePhoto: "",
      safetyScore: 100,
      isVolunteer: false,
      checkInInterval: 30,
      reminderEnabled: true,
      createdAt: DateTime.now(),
      lastLogin: DateTime.now(),
      isActive: true,
    ),

    UserModel(
      uid: "user002",
      fullName: "Priya Sharma",
      email: "priya@gmail.com",
      phone: "9123456780",
      occupation: "Teacher",
      dateOfBirth: DateTime(1998, 8, 12),
      gender: "Female",
      language: "Hindi",
      address: "Dispur",
      city: "Guwahati",
      profilePhoto: "",
      safetyScore: 92,
      isVolunteer: true,
      checkInInterval: 20,
      reminderEnabled: true,
      createdAt: DateTime.now(),
      lastLogin: DateTime.now(),
      isActive: true,
    ),
  ];
}

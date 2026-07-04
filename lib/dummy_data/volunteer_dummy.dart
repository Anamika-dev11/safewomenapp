import '../models/volunteer_model.dart';

class VolunteerDummy {
  static List<VolunteerModel> volunteers = [
    VolunteerModel(
      userId: 'user_001',
      isVerified: true,
      isAvailable: true,
      skills: ['First Aid', 'Self Defense', 'Emergency Response'],
      city: 'Guwahati',
      rating: 4.9,
      totalHelps: 56,
      verificationStatus: 'Verified',
      registeredAt: DateTime.now(),
    ),

    VolunteerModel(
      userId: 'user_002',
      isVerified: true,
      isAvailable: false,
      skills: ['Medical Support', 'Counselling'],
      city: 'Jorhat',
      rating: 4.7,
      totalHelps: 33,
      verificationStatus: 'Verified',
      registeredAt: DateTime.now(),
    ),

    VolunteerModel(
      userId: 'user_003',
      isVerified: false,
      isAvailable: false,
      skills: ['Driving'],
      city: 'Silchar',
      rating: 0.0,
      totalHelps: 0,
      verificationStatus: 'Pending',
      registeredAt: DateTime.now(),
    ),
  ];
}

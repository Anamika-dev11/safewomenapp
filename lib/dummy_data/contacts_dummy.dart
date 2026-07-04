import '../models/trusted_contact_model.dart';

class ContactsDummy {
  ContactsDummy._();

  static final List<TrustedContactModel> contacts = [
    TrustedContactModel(
      contactId: "contact001",
      name: "Father",
      relation: "Father",
      phone: "9876543210",
      email: "father@gmail.com",
      canTrackLocation: true,
      receiveSOS: true,
      priority: 1,
    ),

    TrustedContactModel(
      contactId: "contact002",
      name: "Mother",
      relation: "Mother",
      phone: "9876543211",
      email: "mother@gmail.com",
      canTrackLocation: true,
      receiveSOS: true,
      priority: 2,
    ),

    TrustedContactModel(
      contactId: "contact003",
      name: "Best Friend",
      relation: "Friend",
      phone: "9876543212",
      email: "friend@gmail.com",
      canTrackLocation: false,
      receiveSOS: true,
      priority: 3,
    ),
  ];
}

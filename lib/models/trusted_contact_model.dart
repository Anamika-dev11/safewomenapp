class TrustedContactModel {
  final String contactId;
  final String name;
  final String relation;
  final String phone;
  final String email;
  final bool canTrackLocation;
  final bool receiveSOS;
  final int priority;

  const TrustedContactModel({
    required this.contactId,
    required this.name,
    required this.relation,
    required this.phone,
    required this.email,
    required this.canTrackLocation,
    required this.receiveSOS,
    required this.priority,
  });
  factory TrustedContactModel.empty() {
    return const TrustedContactModel(
      contactId: '',
      name: '',
      relation: '',
      phone: '',
      email: '',
      canTrackLocation: true,
      receiveSOS: true,
      priority: 1,
    );
  }
  //convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'contactId': contactId,
      'name': name,
      'relation': relation,
      'phone': phone,
      'email': email,
      'canTrackLocation': canTrackLocation,
      'receiveSOS': receiveSOS,
      'priority': priority,
    };
  }

  factory TrustedContactModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return TrustedContactModel(
      contactId: documentId,
      name: map['name'] ?? '',
      relation: map['relation'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      canTrackLocation: map['canTrackLocation'] ?? true,
      receiveSOS: map['receiveSOS'] ?? true,
      priority: map['priority'] ?? 1,
    );
  }

  TrustedContactModel copyWith({
    String? contactId,
    String? name,
    String? relation,
    String? phone,
    String? email,
    bool? canTrackLocation,
    bool? receiveSOS,
    int? priority,
  }) {
    return TrustedContactModel(
      contactId: contactId ?? this.contactId,
      name: name ?? this.name,
      relation: relation ?? this.relation,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      canTrackLocation: canTrackLocation ?? this.canTrackLocation,
      receiveSOS: receiveSOS ?? this.receiveSOS,
      priority: priority ?? this.priority,
    );
  }

  @override
  String toString() {
    return ''' TrustedContactModel(contactId: $contactId,name: $name,relation: $relation,phone: $phone,email: $email,canTrackLocation: $canTrackLocation,receiveSOS: $receiveSOS,priority: $priority)''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrustedContactModel &&
          runtimeType == other.runtimeType &&
          contactId == other.contactId;
  @override
  // TODO: implement hashCode
  int get hashCode => contactId.hashCode;
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:safe_women/utils/admin_permissions.dart';

class AdminModel {
  final String adminId;

  final String fullName;
  final String email;
  final String phoneNumber;
  final String profilePhoto;

  final String role;
  // Super Admin, Admin, Moderator, Support

  final Map<String, bool> permissions;

  final bool isActive;

  final DateTime? lastLogin;

  final DateTime? createdAt;

  const AdminModel({
    required this.adminId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.profilePhoto,
    required this.role,
    required this.permissions,
    required this.isActive,
    this.lastLogin,
    this.createdAt,
  });

  /// Empty Model
  factory AdminModel.empty() {
    return const AdminModel(
      adminId: '',
      fullName: '',
      email: '',
      phoneNumber: '',
      profilePhoto: '',
      role: 'Moderator',
      permissions: {
        AdminPermissions.manageUsers: false,
        AdminPermissions.verifyVolunteers: false,
        AdminPermissions.verifyIncidents: false,
        AdminPermissions.manageCommunity: false,
        AdminPermissions.manageContent: false,
        AdminPermissions.manageResources: false,
        AdminPermissions.sendNotifications: false,
        AdminPermissions.viewAnalytics: false,
        AdminPermissions.manageSettings: false,
      },
      isActive: true,
      lastLogin: null,
      createdAt: null,
    );
  }

  /// Firestore -> Model
  factory AdminModel.fromMap(Map<String, dynamic> map, String documentId) {
    return AdminModel(
      adminId: documentId,
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      profilePhoto: map['profilePhoto'] ?? '',
      role: map['role'] ?? 'Moderator',
      permissions: Map<String, bool>.from(map['permissions'] ?? {}),
      isActive: map['isActive'] ?? true,
      lastLogin: (map['lastLogin'] as Timestamp?)?.toDate(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Model -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePhoto': profilePhoto,
      'role': role,
      'permissions': permissions,
      'isActive': isActive,
      'lastLogin': lastLogin != null ? Timestamp.fromDate(lastLogin!) : null,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// CopyWith
  AdminModel copyWith({
    String? adminId,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profilePhoto,
    String? role,
    Map<String, bool>? permissions,
    bool? isActive,
    DateTime? lastLogin,
    DateTime? createdAt,
  }) {
    return AdminModel(
      adminId: adminId ?? this.adminId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      role: role ?? this.role,
      permissions: permissions ?? this.permissions,
      isActive: isActive ?? this.isActive,
      lastLogin: lastLogin ?? this.lastLogin,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return '''
AdminModel(
  adminId: $adminId,
  fullName: $fullName,
  role: $role,
  isActive: $isActive
)
''';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminModel &&
          runtimeType == other.runtimeType &&
          adminId == other.adminId;

  @override
  int get hashCode => adminId.hashCode;
}

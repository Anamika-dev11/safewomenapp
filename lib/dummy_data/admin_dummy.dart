import '../models/admin_model.dart';
import '../utils/admin_permissions.dart';

class AdminDummy {
  static List<AdminModel> admins = [
    AdminModel(
      adminId: 'admin_001',
      fullName: 'Super Admin',
      email: 'superadmin@safewomen.com',
      phoneNumber: '+919876543210',
      profilePhoto: '',
      role: 'Super Admin',
      permissions: {
        AdminPermissions.manageUsers: true,
        AdminPermissions.verifyVolunteers: true,
        AdminPermissions.verifyIncidents: true,
        AdminPermissions.manageCommunity: true,
        AdminPermissions.manageContent: true,
        AdminPermissions.manageResources: true,
        AdminPermissions.sendNotifications: true,
        AdminPermissions.viewAnalytics: true,
        AdminPermissions.manageSettings: true,
      },
      isActive: true,
      lastLogin: DateTime.now(),
      createdAt: DateTime.now(),
    ),

    AdminModel(
      adminId: 'admin_002',
      fullName: 'Community Moderator',
      email: 'moderator@safewomen.com',
      phoneNumber: '+919876543211',
      profilePhoto: '',
      role: 'Moderator',
      permissions: {
        AdminPermissions.manageUsers: false,
        AdminPermissions.verifyVolunteers: false,
        AdminPermissions.verifyIncidents: true,
        AdminPermissions.manageCommunity: true,
        AdminPermissions.manageContent: true,
        AdminPermissions.manageResources: false,
        AdminPermissions.sendNotifications: false,
        AdminPermissions.viewAnalytics: true,
        AdminPermissions.manageSettings: false,
      },
      isActive: true,
      lastLogin: DateTime.now(),
      createdAt: DateTime.now(),
    ),

    AdminModel(
      adminId: 'admin_003',
      fullName: 'Support Executive',
      email: 'support@safewomen.com',
      phoneNumber: '+919876543212',
      profilePhoto: '',
      role: 'Support',
      permissions: {
        AdminPermissions.manageUsers: false,
        AdminPermissions.verifyVolunteers: false,
        AdminPermissions.verifyIncidents: false,
        AdminPermissions.manageCommunity: false,
        AdminPermissions.manageContent: false,
        AdminPermissions.manageResources: false,
        AdminPermissions.sendNotifications: true,
        AdminPermissions.viewAnalytics: false,
        AdminPermissions.manageSettings: false,
      },
      isActive: true,
      lastLogin: DateTime.now(),
      createdAt: DateTime.now(),
    ),
  ];
}

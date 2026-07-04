import 'package:cloud_firestore/cloud_firestore.dart';

class AppSettingsModel {
  final bool maintenanceMode;
  final bool allowRegistration;
  final bool enableVolunteerModule;
  final bool enableCommunityModule;

  final String latestAppVersion;
  final String minimumSupportedVersion;

  final List<String> supportedLanguages;

  final List<String> emergencyNumbers;

  final DateTime? updatedAt;

  const AppSettingsModel({
    required this.maintenanceMode,
    required this.allowRegistration,
    required this.enableVolunteerModule,
    required this.enableCommunityModule,
    required this.latestAppVersion,
    required this.minimumSupportedVersion,
    required this.supportedLanguages,
    required this.emergencyNumbers,
    this.updatedAt,
  });

  factory AppSettingsModel.empty() {
    return const AppSettingsModel(
      maintenanceMode: false,
      allowRegistration: true,
      enableVolunteerModule: true,
      enableCommunityModule: true,
      latestAppVersion: '1.0.0',
      minimumSupportedVersion: '1.0.0',
      supportedLanguages: ['English'],
      emergencyNumbers: ['112'],
      updatedAt: null,
    );
  }

  factory AppSettingsModel.fromMap(Map<String, dynamic> map) {
    return AppSettingsModel(
      maintenanceMode: map['maintenanceMode'] ?? false,
      allowRegistration: map['allowRegistration'] ?? true,
      enableVolunteerModule: map['enableVolunteerModule'] ?? true,
      enableCommunityModule: map['enableCommunityModule'] ?? true,
      latestAppVersion: map['latestAppVersion'] ?? '1.0.0',
      minimumSupportedVersion: map['minimumSupportedVersion'] ?? '1.0.0',
      supportedLanguages: List<String>.from(map['supportedLanguages'] ?? []),
      emergencyNumbers: List<String>.from(map['emergencyNumbers'] ?? []),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'maintenanceMode': maintenanceMode,
      'allowRegistration': allowRegistration,
      'enableVolunteerModule': enableVolunteerModule,
      'enableCommunityModule': enableCommunityModule,
      'latestAppVersion': latestAppVersion,
      'minimumSupportedVersion': minimumSupportedVersion,
      'supportedLanguages': supportedLanguages,
      'emergencyNumbers': emergencyNumbers,
      'updatedAt': updatedAt != null
          ? Timestamp.fromDate(updatedAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  AppSettingsModel copyWith({
    bool? maintenanceMode,
    bool? allowRegistration,
    bool? enableVolunteerModule,
    bool? enableCommunityModule,
    String? latestAppVersion,
    String? minimumSupportedVersion,
    List<String>? supportedLanguages,
    List<String>? emergencyNumbers,
    DateTime? updatedAt,
  }) {
    return AppSettingsModel(
      maintenanceMode: maintenanceMode ?? this.maintenanceMode,
      allowRegistration: allowRegistration ?? this.allowRegistration,
      enableVolunteerModule:
          enableVolunteerModule ?? this.enableVolunteerModule,
      enableCommunityModule:
          enableCommunityModule ?? this.enableCommunityModule,
      latestAppVersion: latestAppVersion ?? this.latestAppVersion,
      minimumSupportedVersion:
          minimumSupportedVersion ?? this.minimumSupportedVersion,
      supportedLanguages: supportedLanguages ?? this.supportedLanguages,
      emergencyNumbers: emergencyNumbers ?? this.emergencyNumbers,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

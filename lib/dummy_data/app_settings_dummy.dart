import '../models/app_settings_model.dart';

class AppSettingsDummy {
  static AppSettingsModel get data {
    return AppSettingsModel(
      maintenanceMode: false,
      allowRegistration: true,
      enableVolunteerModule: true,
      enableCommunityModule: true,
      latestAppVersion: '1.0.0',
      minimumSupportedVersion: '1.0.0',
      supportedLanguages: const ['English', 'Hindi', 'Bengali', 'Assamese'],
      emergencyNumbers: const ['112', '1091', '181'],
      updatedAt: DateTime.now(),
    );
  }
}

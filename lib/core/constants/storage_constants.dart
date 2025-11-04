/// Storage keys for local data persistence
class StorageConstants {
  // Authentication
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserRole = 'user_role';
  static const String keyIsLoggedIn = 'is_logged_in';

  // User Preferences
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyBiometricEnabled = 'biometric_enabled';

  // Cache
  static const String keyLastSyncTime = 'last_sync_time';
  static const String keyCachedMembers = 'cached_members';
  static const String keyCachedAttendance = 'cached_attendance';

  // Onboarding
  static const String keyOnboardingCompleted = 'onboarding_completed';
  static const String keyFirstLaunch = 'first_launch';

  // Database
  static const String databaseName = 'gym_management.db';
  static const int databaseVersion = 1;

  // Hive Boxes
  static const String boxUser = 'user_box';
  static const String boxMembers = 'members_box';
  static const String boxAttendance = 'attendance_box';
  static const String boxSettings = 'settings_box';
}

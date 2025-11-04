/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'Gym Management';
  static const String appVersion = '1.0.0';

  // Date formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Pagination
  static const int pageSize = 20;
  static const int initialPage = 1;

  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleTrainer = 'trainer';
  static const String roleMember = 'member';

  // Gender
  static const String genderMale = 'male';
  static const String genderFemale = 'female';
  static const String genderOther = 'other';

  // Membership Status
  static const String membershipActive = 'active';
  static const String membershipExpired = 'expired';
  static const String membershipSuspended = 'suspended';

  // Payment Status
  static const String paymentPending = 'pending';
  static const String paymentCompleted = 'completed';
  static const String paymentFailed = 'failed';

  // Payment Methods
  static const String paymentCash = 'cash';
  static const String paymentCard = 'card';
  static const String paymentUPI = 'upi';
  static const String paymentOnline = 'online';

  // Membership Plans Duration
  static const int monthlyPlanDays = 30;
  static const int quarterlyPlanDays = 90;
  static const int halfYearlyPlanDays = 180;
  static const int yearlyPlanDays = 365;

  // Notification Types
  static const String notificationPaymentReminder = 'payment_reminder';
  static const String notificationMembershipExpiry = 'membership_expiry';
  static const String notificationClassUpdate = 'class_update';
  static const String notificationPromotion = 'promotion';

  // Image Quality
  static const int imageQuality = 80;
  static const double maxImageWidth = 1024;
  static const double maxImageHeight = 1024;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;
}

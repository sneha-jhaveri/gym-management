/// API related constants
class ApiConstants {
  // Base URL - Replace with your actual API URL
  static const String baseUrl = 'https://api.gymmanagement.com/v1';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Auth endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String forgotPasswordEndpoint = '/auth/forgot-password';

  // Members endpoints
  static const String membersEndpoint = '/members';
  static const String memberDetailEndpoint = '/members/{id}';
  static const String memberSearchEndpoint = '/members/search';

  // Membership endpoints
  static const String membershipPlansEndpoint = '/membership-plans';
  static const String activateMembershipEndpoint = '/memberships/activate';
  static const String renewMembershipEndpoint = '/memberships/renew';

  // Attendance endpoints
  static const String attendanceEndpoint = '/attendance';
  static const String checkInEndpoint = '/attendance/check-in';
  static const String checkOutEndpoint = '/attendance/check-out';
  static const String attendanceHistoryEndpoint = '/attendance/history';

  // Trainers endpoints
  static const String trainersEndpoint = '/trainers';
  static const String trainerDetailEndpoint = '/trainers/{id}';
  static const String trainerScheduleEndpoint = '/trainers/{id}/schedule';

  // Payments endpoints
  static const String paymentsEndpoint = '/payments';
  static const String paymentHistoryEndpoint = '/payments/history';
  static const String initiatePaymentEndpoint = '/payments/initiate';
  static const String verifyPaymentEndpoint = '/payments/verify';

  // Classes endpoints
  static const String classesEndpoint = '/classes';
  static const String classDetailEndpoint = '/classes/{id}';
  static const String enrollClassEndpoint = '/classes/{id}/enroll';
  static const String classScheduleEndpoint = '/classes/schedule';

  // Dashboard endpoints
  static const String dashboardStatsEndpoint = '/dashboard/stats';
  static const String revenueAnalyticsEndpoint = '/dashboard/revenue';

  // Reports endpoints
  static const String memberReportsEndpoint = '/reports/members';
  static const String financialReportsEndpoint = '/reports/financial';
  static const String attendanceReportsEndpoint = '/reports/attendance';
}

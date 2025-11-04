/// Route names for navigation
class AppRoutes {
  // Auth routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main routes
  static const String dashboard = '/dashboard';
  static const String home = '/home';

  // Members routes
  static const String membersList = '/members';
  static const String memberDetail = '/members/detail';
  static const String addMember = '/members/add';
  static const String editMember = '/members/edit';

  // Membership routes
  static const String membershipPlans = '/membership-plans';
  static const String activateMembership = '/membership/activate';

  // Attendance routes
  static const String attendance = '/attendance';
  static const String checkIn = '/attendance/check-in';
  static const String attendanceHistory = '/attendance/history';

  // Trainers routes
  static const String trainersList = '/trainers';
  static const String trainerDetail = '/trainers/detail';
  static const String addTrainer = '/trainers/add';

  // Payments routes
  static const String payments = '/payments';
  static const String paymentDetail = '/payments/detail';
  static const String makePayment = '/payments/make';
  static const String paymentHistory = '/payments/history';

  // Classes routes
  static const String classesList = '/classes';
  static const String classDetail = '/classes/detail';
  static const String addClass = '/classes/add';
  static const String classSchedule = '/classes/schedule';

  // Reports routes
  static const String reports = '/reports';
  static const String memberReports = '/reports/members';
  static const String financialReports = '/reports/financial';
  static const String attendanceReports = '/reports/attendance';

  // Settings routes
  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
}

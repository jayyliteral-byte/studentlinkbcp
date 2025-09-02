import 'package:flutter/material.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/academic_department_detail/academic_department_detail.dart';
import '../presentation/announcements/announcements.dart';
import '../presentation/submit_concern/submit_concern.dart';
import '../presentation/concern_history/concern_history.dart';
import '../presentation/concern_detail/concern_detail.dart';
import '../presentation/student_services_detail/student_services_detail.dart';
import '../presentation/messages/messages_screen.dart';
import '../presentation/notifications/notifications_screen.dart';
import '../presentation/profile/profile_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String homeDashboard = '/home-dashboard';
  static const String login = '/login-screen';
  static const String academicDepartmentDetail = '/academic-department-detail';
  static const String announcements = '/announcements';
  static const String submitConcern = '/submit-concern';
  static const String concernHistory = '/concern-history';
  static const String concernDetail = '/concern-detail';
  static const String studentServicesDetail = '/student-services-detail';
  static const String messages = '/messages';
  static const String notifications = '/notifications';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const LoginScreen(),
    homeDashboard: (context) => const HomeDashboard(),
    login: (context) => const LoginScreen(),
    academicDepartmentDetail: (context) => const AcademicDepartmentDetail(),
    announcements: (context) => const Announcements(),
    submitConcern: (context) => const SubmitConcern(),
    concernHistory: (context) => const ConcernHistory(),
    concernDetail: (context) => const ConcernDetail(),
    studentServicesDetail: (context) => const StudentServicesDetail(),
    messages: (context) => const MessagesScreen(),
    notifications: (context) => const NotificationsScreen(),
    profile: (context) => const ProfileScreen(),
    // TODO: Add your other routes here
  };
}

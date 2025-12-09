import 'package:flutter/material.dart';
import 'package:snaplaw/screens/splash/splash_screen.dart';
import 'package:snaplaw/screens/welcome/welcome_screen.dart';
import 'package:snaplaw/screens/login_screen.dart';
import 'package:snaplaw/screens/auth/role_selection.dart';
import 'package:snaplaw/screens/auth/signup_screen.dart';
import 'package:snaplaw/screens/dashboards/client_dashboard.dart';
import 'package:snaplaw/screens/dashboards/lawyer_dashboard.dart';
import 'package:snaplaw/screens/dashboards/citizen_dashboard.dart';
import 'package:snaplaw/screens/client/lawyer_list.dart';
import 'package:snaplaw/screens/client/lawyer_profile.dart';
import 'package:snaplaw/screens/client/post_case.dart';
import 'package:snaplaw/screens/citizen/guides_list.dart';
import 'package:snaplaw/screens/citizen/guide_detail.dart';
import 'package:snaplaw/screens/bot/chat_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String roleSelection = '/role-selection';
  static const String signup = '/signup';
  static const String clientDashboard = '/client-dashboard';
  static const String lawyerDashboard = '/lawyer-dashboard';
  static const String citizenDashboard = '/citizen-dashboard';
  static const String lawyerList = '/lawyer-list';
  static const String lawyerProfile = '/lawyer-profile';
  static const String postCase = '/post-case';
  static const String guides = '/guides';
  static const String guideDetail = '/guide-detail';
  static const String chat = '/chat';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => const SplashScreen(),
      welcome: (context) => const WelcomeScreen(),
      login: (context) => const LoginScreen(),
      roleSelection: (context) => const RoleSelectionScreen(),
      signup: (context) => const SignupScreen(),
      clientDashboard: (context) => const ClientDashboard(),
      lawyerDashboard: (context) => const LawyerDashboard(),
      citizenDashboard: (context) => const CitizenDashboard(),
      lawyerList: (context) => const LawyerListScreen(),
      lawyerProfile: (context) => const LawyerProfileScreen(),
      postCase: (context) => const PostCaseScreen(),
      guides: (context) => const GuidesListScreen(),
      guideDetail: (context) => const GuideDetailScreen(),
      chat: (context) => const ChatScreen(),
    };
  }
}

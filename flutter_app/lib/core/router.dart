import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/home_screen.dart';
import '../screens/job_detail_screen.dart';
import '../screens/saved_jobs_screen.dart';
import '../screens/application_history_screen.dart';
import '../screens/news_screen.dart';
import '../screens/admin_panel_screen.dart';
import '../screens/employer_dashboard_screen.dart';
import '../screens/post_job_screen.dart';
import '../screens/manage_candidates_screen.dart';
import '../screens/my_jobs_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/employer_analytics_screen.dart';
import '../screens/all_jobs_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/job_detail':
        final job = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => JobDetailScreen(job: job));
      case '/saved_jobs':
        return MaterialPageRoute(builder: (_) => const SavedJobsScreen());
      case '/application_history':
        return MaterialPageRoute(builder: (_) => const ApplicationHistoryScreen());
      case '/news':
        return MaterialPageRoute(builder: (_) => const NewsScreen());
      case '/admin':
        return MaterialPageRoute(builder: (_) => const AdminPanelScreen());
          case '/employer':
            return MaterialPageRoute(builder: (_) => const EmployerDashboardScreen());
          case '/post_job':
            return MaterialPageRoute(builder: (_) => const PostJobScreen());
          case '/manage_candidates':
            return MaterialPageRoute(builder: (_) => const ManageCandidatesScreen());
          case '/my_jobs':
            return MaterialPageRoute(builder: (_) => const MyJobsScreen());
          case '/employer_analytics':
            return MaterialPageRoute(builder: (_) => const EmployerAnalyticsScreen());
          case '/all_jobs':
            return MaterialPageRoute(builder: (_) => const AllJobsScreen());
          case '/profile':
            return MaterialPageRoute(builder: (_) => const ProfileScreen());
          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                body: Center(child: Text('No route defined for ${settings.name}')),
              ),
            );
    }
  }
}


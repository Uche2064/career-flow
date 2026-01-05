import 'package:career_flow/features/application/presentation/pages/applications_page.dart';
import 'package:career_flow/features/authentication/presentation/pages/login_page.dart';
import 'package:career_flow/features/authentication/presentation/pages/register_page.dart';
import 'package:career_flow/features/job/presentation/pages/jobs_page.dart';
import 'package:career_flow/features/template/presentation/pages/home_page.dart';
import 'package:career_flow/router/route_names.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.login,
    routes: [
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => LoginPage()
      ),
      GoRoute(
        path: RouteNames.register,
        builder: (context, state) => RegisterPage()
      ),
      GoRoute(
        path: RouteNames.home,
        builder: (context, state) => HomePage()
      ),
      GoRoute(
        path: RouteNames.jobs,
        builder: (context, state) => JobsPage()
      ),
      GoRoute(
        path: RouteNames.applications,
        builder: (context, state) => ApplicationsPage()
      )
    ]
  );
}
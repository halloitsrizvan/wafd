import 'package:go_router/go_router.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/welcome_screen.dart';
import '../../features/registration/presentation/registration_screen.dart';
import '../../features/contributions/presentation/contribution_screen.dart';
import '../../features/checkout/presentation/status_screen.dart';
import '../../features/about/presentation/about_screen.dart';
import '../../features/receipts/presentation/recent_screen.dart';

final appRouter = GoRouter(initialLocation: '/welcome', routes: [
  GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
  GoRoute(
      path: '/',
      builder: (_, s) =>
          HomeScreen(signedIn: s.uri.queryParameters['signedIn'] == 'true')),
  GoRoute(
      path: '/register/:role',
      builder: (_, s) =>
          RegistrationScreen(role: s.pathParameters['role'] ?? 'wellwisher')),
  GoRoute(path: '/contribute', builder: (_, __) => const ContributionScreen()),
  GoRoute(
      path: '/status/:id',
      builder: (_, s) => StatusScreen(id: s.pathParameters['id']!)),
  GoRoute(path: '/recent', builder: (_, __) => const RecentScreen()),
  GoRoute(path: '/about', builder: (_, __) => const AboutScreen())
]);

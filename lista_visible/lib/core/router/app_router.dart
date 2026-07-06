import 'package:go_router/go_router.dart';
import '../../screens/login_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/detail_screen.dart';
import '../../entities/country.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),GoRoute(
  path: '/detail',
  builder: (context, state) {
    final country = state.extra as Country;
    return DetailScreen(country: country);
  },

),
  ],
);

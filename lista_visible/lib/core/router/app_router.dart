import 'package:go_router/go_router.dart';

import '../../screens/login_screen.dart';
import '../../screens/register_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/detail_screen.dart';
import '../../screens/add_country_screen.dart';
import '../../screens/edit_country_screen.dart';

import '../../entities/country.dart';

final appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) {
        return const RegisterScreen();
      },
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) {
        return const HomeScreen();
      },
    ),

    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final country = state.extra as Country;

        return DetailScreen(
          country: country,
        );
      },
    ),

    GoRoute(
      path: '/add',
      builder: (context, state) {
        return const AddCountryScreen();
      },
    ),

    GoRoute(
      path: '/edit',
      builder: (context, state) {
        final country = state.extra as Country;

        return EditCountryScreen(
          country: country,
        );
      },
    ),
  ],
);
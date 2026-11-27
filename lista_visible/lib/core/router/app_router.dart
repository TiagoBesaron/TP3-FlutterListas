import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../entities/country.dart';
import '../../providers/auth_provider.dart';
import '../../screens/add_country_screen.dart';
import '../../screens/detail_screen.dart';
import '../../screens/edit_country_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/login_screen.dart';
import '../../screens/register_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      if (authState.isLoading) return null;

      final isLoggedIn = authState.value != null;
      final isAuthRoute =
          state.matchedLocation == '/' || state.matchedLocation == '/register';

      if (!isLoggedIn && !isAuthRoute) {
        return '/';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return DetailScreen(countryId: id);
        },
      ),
      GoRoute(
        path: '/add',
        builder: (context, state) => const AddCountryScreen(),
      ),
      GoRoute(
        path: '/edit',
        builder: (context, state) {
          final country = state.extra as Country;
          return EditCountryScreen(country: country);
        },
      ),
    ],
  );
});
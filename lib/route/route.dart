// Create a GoRouter instance

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import 'package:untitled/SettingsScreen.dart';
import 'package:untitled/homeScreen/home_screen.dart';
import 'package:untitled/registrstion/registration_screen.dart';
import 'package:untitled/welcome/welcome_screen.dart';
import '../foodScan/health_condition_screen.dart';
import '../food_scanner/views/food_scan_screen.dart';
import '../home_screen.dart';
import '../loginScreen/LoginScreen.dart';
import '../utils/AuthService.dart';

class AppRouter {
  final AuthService authService;

  AppRouter(this.authService);

  late GoRouter router = GoRouter(
    initialLocation: '/welcome',
    redirect: (context, state) {
      final isLoggedIn = authService.isLoggedIn.value;
      final isLoggingIn = state.matchedLocation == '/login';
      final isRegistering = state.matchedLocation == '/register';
      final isWelcome = state.matchedLocation == '/welcome';

      if (isLoggedIn == AuthStatus.notRegistered && isWelcome) {
        return '/welcome';
      }
      if (isLoggedIn == AuthStatus.notRegistered && isRegistering) {
        return '/register';
      }

      if (isLoggedIn == AuthStatus.registered && isLoggingIn) {
        return '/login';
      }

      if (isLoggedIn == AuthStatus.loggedIn && !isLoggingIn && !isRegistering) {
        if (isWelcome) {
          return "/";
        }
        return state.matchedLocation;
      }

      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/welcome',
        builder: (BuildContext context, GoRouterState state) {
          return const WelcomeScreen();
        },
      ),
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) {
          return LoginScreen();
        },
      ),
      GoRoute(
        path: '/register',
        builder: (BuildContext context, GoRouterState state) {
          return RegisterScreen();
        },
      ),
      ShellRoute(
        builder: (BuildContext context, GoRouterState state, Widget child) {
          return HomeScreen(
            key: state.pageKey,
            child: child,
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: '/',
            builder: (BuildContext context, GoRouterState state) {
              return const MedicineListScreen();
            },
          ),
          GoRoute(
            path: '/profile',
            builder: (BuildContext context, GoRouterState state) {
              return const HealthConditionScreen();
            },
          ),
          GoRoute(
            path: '/settings',
            builder: (BuildContext context, GoRouterState state) {
              return const SettingScreen();
            },
          ),
          GoRoute(
            path: '/scan_food',
            builder: (BuildContext context, GoRouterState state) {
              return const FoodScanScreen();
            },
          ),
        ],
      ),
    ],
  );
}

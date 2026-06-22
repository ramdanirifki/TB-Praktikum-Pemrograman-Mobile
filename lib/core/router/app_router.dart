import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/home/screens/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: false, // Set to false untuk production
    redirect: (context, state) {
      // While loading, stay on splash
      if (authState.isLoading) {
        if (state.matchedLocation != '/splash') {
          return '/splash';
        }
        return null;
      }

      // Check if user is authenticated
      final isLoggedIn = authState.valueOrNull != null;
      final currentLocation = state.matchedLocation;

      // List of public routes that don't require auth
      final publicRoutes = ['/login', '/register', '/splash'];
      final isOnPublicRoute = publicRoutes.contains(currentLocation);

      // If loading, stay on splash
      if (authState.isLoading) {
        return '/splash';
      }

      // If not logged in and trying to access protected route
      if (!isLoggedIn && !isOnPublicRoute) {
        return '/login';
      }

      // If logged in and on auth route (but not splash), go to home
      if (isLoggedIn && isOnPublicRoute && currentLocation != '/splash') {
        return '/';
      }

      // If on splash and not loading anymore, decide where to go
      if (currentLocation == '/splash' && !authState.isLoading) {
        return isLoggedIn ? '/' : '/login';
      }

      return null;
    },
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // Main App Shell (protected route)
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
        routes: [
          // Nested routes can be added here (events, orders, tickets, profile)
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});

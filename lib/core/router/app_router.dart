import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/profile_setup_screen.dart';
import '../../features/home/presentation/screens/main_screen.dart';
import '../../features/nearby/presentation/screens/nearby_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/explore/presentation/screens/explore_screen.dart';
import '../../features/guides/presentation/screens/guides_screen.dart';
import '../../features/guides/presentation/screens/guide_detail_screen.dart';
import '../../features/guides/presentation/screens/become_guider_screen.dart';
import '../../features/ai/presentation/screens/ai_chat_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/places/presentation/screens/place_detail_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoading = authState.isLoading;
      final isLoggedIn = authState.value != null;
      final isOnboarding = state.matchedLocation == '/onboarding';
      final isLogin = state.matchedLocation == '/login';
      final isProfileSetup = state.matchedLocation == '/profile-setup';

      // Show splash while loading
      if (isLoading) {
        return '/';
      }

      // If not logged in, redirect to login (except onboarding)
      if (!isLoggedIn && !isLogin && !isOnboarding) {
        return '/login';
      }

      // If logged in but no name, go to profile setup
      if (isLoggedIn && authState.value!.name.isEmpty && !isProfileSetup) {
        return '/profile-setup';
      }

      // If logged in and has name, redirect to main app
      if (isLoggedIn && authState.value!.name.isNotEmpty && 
          (isLogin || isOnboarding || isProfileSetup)) {
        return '/nearby';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainScreen(child: child),
        routes: [
          GoRoute(
            path: '/nearby',
            builder: (context, state) => const NearbyScreen(),
          ),
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: '/explore',
            builder: (context, state) => const ExploreScreen(),
          ),
          GoRoute(
            path: '/guides',
            builder: (context, state) => const GuidesScreen(),
          ),
          GoRoute(
            path: '/ai',
            builder: (context, state) => const AIChatScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/place/:id',
        builder: (context, state) {
          final placeId = state.pathParameters['id']!;
          return PlaceDetailScreen(placeId: placeId);
        },
      ),
      GoRoute(
        path: '/guide/:id',
        builder: (context, state) {
          final guideId = state.pathParameters['id']!;
          return GuideDetailScreen(guideId: guideId);
        },
      ),
      GoRoute(
        path: '/become-guider',
        builder: (context, state) => const BecomeGuiderScreen(),
      ),
    ],
  );
});

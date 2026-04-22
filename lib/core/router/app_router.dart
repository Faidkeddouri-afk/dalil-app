import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/onboarding/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/role_selection_screen.dart';
import '../../features/auth/sign_up_screen.dart';
import '../../features/auth/sign_in_screen.dart';
import '../../features/auth/phone_verification_screen.dart';
import '../../features/talib/home/talib_home_screen.dart';
import '../../features/murshid/dashboard/murshid_dashboard_screen.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';

const String kRouteSplash = '/';
const String kRouteOnboarding = '/onboarding';
const String kRouteRoleSelection = '/role-selection';
const String kRouteSignIn = '/auth/sign-in';
const String kRouteSignUp = '/auth/sign-up';
const String kRoutePhoneVerification = '/auth/verify';
const String kRouteTalibHome = '/talib/home';
const String kRouteMurshidDashboard = '/murshid/dashboard';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final userProfile = ref.watch(userProfileProvider);

  return GoRouter(
    initialLocation: kRouteSplash,
    redirect: (context, state) {
      final isLoadingAuth = authState.isLoading;
      if (isLoadingAuth) return null;

      final user = authState.valueOrNull;
      final isAuthenticated = user != null;
      final loc = state.matchedLocation;

      const publicRoutes = [
        kRouteSplash,
        kRouteOnboarding,
        kRouteRoleSelection,
        kRouteSignIn,
        kRouteSignUp,
        kRoutePhoneVerification,
      ];

      if (!isAuthenticated && !publicRoutes.contains(loc)) {
        return kRouteSignIn;
      }

      if (isAuthenticated &&
          (loc == kRouteSignIn ||
              loc == kRouteSignUp ||
              loc == kRoutePhoneVerification ||
              loc == kRouteRoleSelection)) {
        final profile = userProfile.valueOrNull;
        if (profile == null) return null;
        return profile.role.name == 'murshid'
            ? kRouteMurshidDashboard
            : kRouteTalibHome;
      }

      return null;
    },
    routes: [
      GoRoute(path: kRouteSplash, builder: (_, __) => const SplashScreen()),
      GoRoute(path: kRouteOnboarding, builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: kRouteRoleSelection, builder: (_, __) => const RoleSelectionScreen()),
      GoRoute(path: kRouteSignIn, builder: (_, __) => const SignInScreen()),
      GoRoute(path: kRouteSignUp, builder: (_, __) => const SignUpScreen(role: 'talib')),
      GoRoute(
        path: kRoutePhoneVerification,
        builder: (context, state) {
          final extra = state.extra as Map<String, String>?;
          return PhoneVerificationScreen(
            verificationId: extra?['verificationId'] ?? '',
            phoneNumber: extra?['phoneNumber'] ?? '',
            isNewUser: extra?['isNewUser'] == 'true',
            role: extra?['role'] ?? 'talib',
          );
        },
      ),
      GoRoute(path: kRouteTalibHome, builder: (_, __) => const TalibHomeScreen()),
      GoRoute(path: kRouteMurshidDashboard, builder: (_, __) => const MurshidDashboardScreen()),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: const Color(0xFF08090C),
      body: Center(
        child: Text(
          'صفحة غير موجودة',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    ),
  );
});

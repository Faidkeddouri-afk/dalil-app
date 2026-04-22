import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/router/app_router.dart';
import '../../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _scaleUp;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleUp = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

    if (!hasSeenOnboarding) {
      if (mounted) context.go(kRouteOnboarding);
      return;
    }

    final authState = ref.read(authStateProvider);
    authState.when(
      data: (user) {
        if (!mounted) return;
        if (user != null) {
          context.go(kRouteTalibHome);
        } else {
          context.go(kRouteSignIn);
        }
      },
      loading: () => context.go(kRouteSignIn),
      error: (_, __) => context.go(kRouteSignIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: Center(
        child: FadeTransition(
          opacity: _fadeIn,
          child: ScaleTransition(
            scale: _scaleUp,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: kViolet,
                    borderRadius: BorderRadius.circular(kRadius24),
                  ),
                  child: const Center(
                    child: Text(
                      'د',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: kFs32,
                        fontWeight: FontWeight.w700,
                        color: kTx1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: kPad16),
                const Text(
                  'DALIL',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: kFs28,
                    fontWeight: FontWeight.w700,
                    color: kTx1,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: kPad8),
                const Text(
                  'دليل',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: kFs20,
                    fontWeight: FontWeight.w400,
                    color: kTx2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

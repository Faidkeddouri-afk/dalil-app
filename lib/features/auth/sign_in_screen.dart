import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/dalil_button.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);

    final authService = ref.read(authServiceProvider);
    String? verificationId;

    await authService.sendOtp(
      phoneNumber: _phoneCtrl.text.trim(),
      onCodeSent: (id) => verificationId = id,
      onError: (err) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(err)));
        }
      },
    );

    setState(() => _isLoading = false);

    if (verificationId != null && mounted) {
      context.go(
        kRoutePhoneVerification,
        extra: {
          'verificationId': verificationId,
          'phoneNumber': _phoneCtrl.text.trim(),
          'isNewUser': 'false',
          'role': 'talib',
        },
      );
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isGoogleLoading = true);
    try {
      final authService = ref.read(authServiceProvider);
      final credential = await authService.signInWithGoogle();
      if (credential == null || !mounted) return;

      final uid = credential.user?.uid;
      if (uid == null) return;

      final firestoreService = ref.read(firestoreServiceProvider);
      final profile = await firestoreService.getUser(uid);

      if (!mounted) return;
      if (profile == null) {
        context.go(kRouteRoleSelection);
      } else {
        context.go(profile.role.name == 'murshid'
            ? kRouteMurshidDashboard
            : kRouteTalibHome);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('فشل الدخول بـ Google')));
      }
    } finally {
      if (mounted) setState(() => _isGoogleLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(kPad24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: kPad48),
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
              Text(
                'مرحباً بعودتك',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: kPad40),
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: _phoneCtrl,
                  decoration: const InputDecoration(
                    labelText: 'رقم الهاتف',
                    hintText: '+213 6XX XXX XXX',
                  ),
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
              ),
              const SizedBox(height: kPad24),
              DalilButton(
                label: 'متابعة برقم الهاتف',
                onPressed: _isLoading ? null : _sendOtp,
                isLoading: _isLoading,
              ),
              const SizedBox(height: kPad16),
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.white12)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: kPad16),
                    child: Text(
                      'أو',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.white12)),
                ],
              ),
              const SizedBox(height: kPad16),
              DalilButton.secondary(
                label: 'الدخول بـ Google',
                onPressed: _isGoogleLoading ? null : _signInWithGoogle,
                isLoading: _isGoogleLoading,
              ),
              const SizedBox(height: kPad32),
              Center(
                child: TextButton(
                  onPressed: () => context.go(kRouteRoleSelection),
                  child: const Text(
                    'حساب جديد؟ سجّل هنا',
                    style: TextStyle(color: kVioletLight, fontFamily: 'Cairo'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

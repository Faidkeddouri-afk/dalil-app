import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/router/app_router.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/dalil_button.dart';

class PhoneVerificationScreen extends ConsumerStatefulWidget {
  final String verificationId;
  final String phoneNumber;
  final bool isNewUser;
  final String role;
  final String? name;
  final String? wilaya;

  const PhoneVerificationScreen({
    super.key,
    required this.verificationId,
    required this.phoneNumber,
    required this.isNewUser,
    required this.role,
    this.name,
    this.wilaya,
  });

  @override
  ConsumerState<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState
    extends ConsumerState<PhoneVerificationScreen> {
  final _otpCtrl = TextEditingController();
  bool _isLoading = false;
  String? _error;

  @override
  void dispose() {
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_otpCtrl.text.trim().length != 6) {
      setState(() => _error = 'أدخل الرمز المكون من 6 أرقام');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final authService = ref.read(authServiceProvider);
      final credential = await authService.verifyOtp(
        verificationId: widget.verificationId,
        smsCode: _otpCtrl.text.trim(),
      );

      final user = credential.user;
      if (user == null) throw Exception('فشل التحقق');

      if (widget.isNewUser) {
        final firestoreService = ref.read(firestoreServiceProvider);
        final alreadyExists = await firestoreService.userExists(user.uid);

        if (!alreadyExists) {
          await firestoreService.createUser(UserModel(
            uid: user.uid,
            name: widget.name ?? '',
            phone: widget.phoneNumber,
            email: user.email ?? '',
            wilaya: widget.wilaya ?? '',
            role: widget.role == 'murshid' ? UserRole.murshid : UserRole.talib,
            photoUrl: '',
            createdAt: Timestamp.now(),
            language: 'ar',
          ));
        }
      }

      if (!mounted) return;
      final role = widget.role;
      context.go(role == 'murshid' ? kRouteMurshidDashboard : kRouteTalibHome);
    } catch (e) {
      setState(() => _error = 'رمز التحقق غير صحيح، حاول مجدداً');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(title: const Text('التحقق من الهاتف')),
      body: Padding(
        padding: const EdgeInsets.all(kPad24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: kPad24),
            Text(
              'أدخل رمز التحقق',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: kPad8),
            Text(
              'تم إرسال رمز مكون من 6 أرقام إلى\n${widget.phoneNumber}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: kPad32),
            TextFormField(
              controller: _otpCtrl,
              decoration: InputDecoration(
                labelText: 'رمز التحقق',
                hintText: '_ _ _ _ _ _',
                errorText: _error,
              ),
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFs24,
                letterSpacing: 8,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: kPad32),
            DalilButton(
              label: 'تحقق',
              onPressed: _isLoading ? null : _verify,
              isLoading: _isLoading,
            ),
            const SizedBox(height: kPad16),
            Center(
              child: TextButton(
                onPressed: () => context.pop(),
                child: const Text(
                  'إعادة إرسال الرمز',
                  style: TextStyle(color: kTx2, fontFamily: 'Cairo'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

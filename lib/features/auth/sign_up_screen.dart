import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/strings.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/dalil_button.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  final String role;
  const SignUpScreen({super.key, required this.role});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String? _selectedWilaya;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedWilaya == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى اختيار الولاية')),
      );
      return;
    }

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
          'isNewUser': 'true',
          'role': widget.role,
          'name': _nameCtrl.text.trim(),
          'wilaya': _selectedWilaya,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(title: const Text('حساب جديد')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kPad24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: kPad16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'الاسم الكامل'),
                validator: Validators.name,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: kPad16),
              TextFormField(
                key: const Key('phone_field'),
                controller: _phoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'رقم الهاتف',
                  hintText: kPhonePlaceholder,
                ),
                keyboardType: TextInputType.phone,
                validator: Validators.phone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: kPad16),
              DropdownButtonFormField<String>(
                value: _selectedWilaya,
                decoration: const InputDecoration(labelText: 'الولاية'),
                dropdownColor: kBg3,
                items: kWilayas
                    .map((w) => DropdownMenuItem(value: w, child: Text(w)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedWilaya = v),
              ),
              const SizedBox(height: kPad32),
              DalilButton(
                label: 'متابعة',
                onPressed: _isLoading ? null : _submit,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

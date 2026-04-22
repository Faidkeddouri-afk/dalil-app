import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/strings.dart';
import '../../core/router/app_router.dart';
import '../../widgets/dalil_button.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String? _selectedRole;

  void _continue() {
    if (_selectedRole == null) return;
    context.go(
      kRouteSignUp,
      extra: {'role': _selectedRole},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(kPad24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: kPad32),
              Text(
                'أنت...',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: kPad8),
              Text(
                'اختر دورك على المنصة',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: kPad40),
              _RoleTile(
                role: 'talib',
                titleAr: kTalibAr,
                subtitleAr: 'أبحث عن توجيه وإجابات',
                emoji: '🎓',
                selected: _selectedRole == 'talib',
                onTap: () => setState(() => _selectedRole = 'talib'),
              ),
              const SizedBox(height: kPad16),
              _RoleTile(
                role: 'murshid',
                titleAr: kMurshidAr,
                subtitleAr: 'أريد إرشاد الآخرين بخبرتي',
                emoji: '🧭',
                selected: _selectedRole == 'murshid',
                onTap: () => setState(() => _selectedRole = 'murshid'),
              ),
              const Spacer(),
              DalilButton(
                label: 'متابعة',
                onPressed: _selectedRole != null ? _continue : null,
              ),
              const SizedBox(height: kPad16),
              Center(
                child: TextButton(
                  onPressed: () => context.go(kRouteSignIn),
                  child: const Text(
                    'لدي حساب بالفعل',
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

class _RoleTile extends StatelessWidget {
  final String role;
  final String titleAr;
  final String subtitleAr;
  final String emoji;
  final bool selected;
  final VoidCallback onTap;

  const _RoleTile({
    required this.role,
    required this.titleAr,
    required this.subtitleAr,
    required this.emoji,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(kPad20),
        decoration: BoxDecoration(
          color: selected ? kVioletDark : kBg2,
          borderRadius: BorderRadius.circular(kRadius16),
          border: Border.all(
            color: selected ? kViolet : Colors.white12,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 36)),
            const SizedBox(width: kPad16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleAr,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: kPad4),
                  Text(
                    subtitleAr,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (selected)
              const Icon(Icons.check_circle, color: kVioletLight, size: kIconMd),
          ],
        ),
      ),
    );
  }
}

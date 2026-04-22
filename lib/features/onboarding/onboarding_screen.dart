import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/router/app_router.dart';
import '../../widgets/dalil_button.dart';

class _OnboardingPage {
  final String emoji;
  final String titleAr;
  final String bodyAr;
  const _OnboardingPage(this.emoji, this.titleAr, this.bodyAr);
}

const _pages = [
  _OnboardingPage(
    '🎓',
    'مرشدك الشخصي في الجزائر',
    'خطواتك الكبيرة تستحق مرشداً حقيقياً يفهم واقعك',
  ),
  _OnboardingPage(
    '🤝',
    'مرشدون موثوقون ومتحقق منهم',
    'كل مرشد مقابلة شخصية، بيوغرافية حقيقية، وتقييم مستمر',
  ),
  _OnboardingPage(
    '📅',
    'جلسة واحدة تغيّر المسار',
    'احجز جلسة مجانية 7 دقائق بدون أي التزام',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);
    if (mounted) context.go(kRouteRoleSelection);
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
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: TextButton(
                onPressed: _finish,
                child: const Text(
                  'تخطى',
                  style: TextStyle(color: kTx3, fontFamily: 'Cairo'),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) => _OnboardingPageView(page: _pages[i]),
              ),
            ),
            _DotsIndicator(count: _pages.length, current: _currentPage),
            const SizedBox(height: kPad24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: kPad24),
              child: _currentPage == _pages.length - 1
                  ? DalilButton(label: 'ابدأ الآن', onPressed: _finish)
                  : DalilButton(
                      label: 'التالي',
                      onPressed: () => _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                    ),
            ),
            const SizedBox(height: kPad32),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  final _OnboardingPage page;
  const _OnboardingPageView({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kPad32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(page.emoji, style: const TextStyle(fontSize: 72)),
          const SizedBox(height: kPad32),
          Text(
            page.titleAr,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: kPad16),
          Text(
            page.bodyAr,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: kTx2),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _DotsIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: kPad4),
          width: i == current ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: i == current ? kViolet : kBg3,
            borderRadius: BorderRadius.circular(kRadiusFull),
          ),
        ),
      ),
    );
  }
}

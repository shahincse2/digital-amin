import 'dart:async';

import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/onboarding_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/onboarding_page.dart';
import '../widgets/onboarding_page_view.dart';

/// প্রথমবার অ্যাপ খুললে দেখানো গাইড; শেষ হলে "দেখা হয়েছে" মনে রেখে মূল পাতায় যায়।
class FirstRunOnboarding extends ConsumerWidget {
  const FirstRunOnboarding({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingScreen(
      onDone: () {
        unawaited(ref.read(onboardingSeenProvider.notifier).markSeen());
        context.goNamed('main-bottom-nav-bar');
      },
    );
  }
}

/// ধাপে ধাপে গাইড। [onDone] ডাকা হয় "শুরু করুন" বা "বাদ দিন" চাপলে।
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _go(int page) {
    unawaited(
      _controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = OnboardingPage.all(l10n);
    final isLast = _index == pages.length - 1;

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 8, top: 4),
                // শেষ ধাপে জায়গা ঠিক রাখতে বাটনটা অদৃশ্য কিন্তু জায়গা নেয়।
                child: Visibility(
                  visible: !isLast,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: TextButton(
                    onPressed: widget.onDone,
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                    ),
                    child: Text(
                      l10n.onboardingSkip,
                      style: const TextStyle(fontSize: 17),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (value) => setState(() => _index = value),
                itemBuilder: (context, index) =>
                    OnboardingPageView(page: pages[index]),
              ),
            ),
            Semantics(
              label: l10n.onboardingPageOf(
                '${_index + 1}'.localized,
                '${pages.length}'.localized,
              ),
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < pages.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == _index ? 28 : 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: i == _index
                              ? AppColors.primaryColor
                              : AppColors.borderColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: Column(
                children: [
                  FilledButton(
                    onPressed: isLast ? widget.onDone : () => _go(_index + 1),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                    ),
                    child: Text(
                      isLast ? l10n.onboardingStart : l10n.onboardingNext,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // প্রথম ধাপে "আগের ধাপ" নেই, তবে জায়গা ঠিক থাকে।
                  Visibility(
                    visible: _index > 0,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: TextButton(
                      onPressed: () => _go(_index - 1),
                      style: TextButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: Text(
                        l10n.onboardingBack,
                        style: const TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

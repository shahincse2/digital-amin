import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../models/onboarding_page.dart';

/// গাইডের এক ধাপের পর্দা। লম্বা লেখা বা বড় ফন্টে স্ক্রল হয়, কাটা পড়ে না।
class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({super.key, required this.page});

  final OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    // জায়গা থাকলে লেখা পর্দার মাঝখানে থাকে; বড় ফন্টে জায়গা কম হলে স্ক্রল করে।
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: AppColors.selectedCardColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      page.icon,
                      size: 60,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Semantics(
                  header: true,
                  child: Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  page.body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.5,
                    color: AppColors.textSecondary,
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

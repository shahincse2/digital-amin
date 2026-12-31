import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_fonts.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:flutter/material.dart';

/// কোনো অংশ আঁকতে গিয়ে ভুল হলে (রিলিজ বিল্ডে) ধূসর স্ক্রিনের বদলে এটা দেখায়।
///
/// `BuildContext`/Theme ছাড়াও চলে, কারণ ত্রুটি যেকোনো জায়গায় হতে পারে।
class FriendlyErrorWidget extends StatelessWidget {
  const FriendlyErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = appL10n;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: AppColors.whiteColor,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Semantics(
              liveRegion: true,
              container: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ExcludeSemantics(
                    child: Icon(Icons.error_outline, size: 48),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.errorScreenTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppFonts.family,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.errorScreenHint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppFonts.family,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

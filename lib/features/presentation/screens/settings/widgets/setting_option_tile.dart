import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

/// "একটি বাছুন" ধরনের সারি: শিরোনাম + ব্যাখ্যা। বাছাইকৃতটিতে ✓ আইকন ও সবুজ সীমানা।
///
/// অবস্থা শুধু রঙে নয়, আইকনেও বোঝা যায়; স্ক্রিন-রিডার "নির্বাচিত" বলে।
class SettingOptionTile extends StatelessWidget {
  const SettingOptionTile({
    super.key,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final String title;

  /// ASCII অঙ্কে লিখুন; দেখানোর সময় ইউজারের অঙ্কে বদলে যায়।
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: selected ? AppColors.selectedCardColor : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? AppColors.primaryColor : AppColors.borderStrong,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    selected ? Icons.check_circle : Icons.circle_outlined,
                    color: selected
                        ? AppColors.primaryColor
                        : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.localized,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description.localized,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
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

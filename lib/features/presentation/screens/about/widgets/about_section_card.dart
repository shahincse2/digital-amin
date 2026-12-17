import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

/// আইকন, শিরোনাম ও লেখাসহ একটি তথ্যের কার্ড।
///
/// [isNotice] সত্য হলে কার্ডটা সতর্কতার রঙে দেখায়। রঙের সাথে আইকন ও শিরোনামও
/// থাকে, তাই শুধু রঙ দিয়ে অর্থ বোঝানো হয় না।
class AboutSectionCard extends StatelessWidget {
  const AboutSectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.isNotice = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool isNotice;

  @override
  Widget build(BuildContext context) {
    final accent = isNotice ? AppColors.warningColor : AppColors.primaryColor;

    return Semantics(
      container: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isNotice ? AppColors.warningBackground : AppColors.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isNotice ? AppColors.warningColor : AppColors.borderColor,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ExcludeSemantics(child: Icon(icon, color: accent)),
                const SizedBox(width: 10),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: accent,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

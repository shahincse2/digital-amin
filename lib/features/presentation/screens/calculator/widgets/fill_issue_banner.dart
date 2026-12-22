import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

/// "মোট জমি" মেলে না তার সতর্কবার্তা। আইকন + লেখা, শুধু রঙে নয়;
/// বদলালে স্ক্রিন-রিডার পড়ে শোনায়।
class FillIssueBanner extends StatelessWidget {
  const FillIssueBanner({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.errorTextColor),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExcludeSemantics(
              child: Icon(
                Icons.warning_amber_rounded,
                color: AppColors.errorTextColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

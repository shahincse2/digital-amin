import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/category_title.dart';
import '../../../../../shared/widgets/models/notification_item.dart';
import '../../../../../shared/widgets/notification_mode.dart';
import '../widgets/measurement_card_section.dart';



class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          AppBarWidget(title: 'Calculator Screen'),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                CategoryTitle(title: 'পরিমাপের মাধ্যম'),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: .min,
                  spacing: 4,
                  children: [
                    ChoiceChip(
                      selectedColor: AppColors.primaryColor,
                      labelStyle: TextStyle(color: Colors.white),
                      checkmarkColor: Colors.white60,
                      label: Text('Feet'), selected: true, onSelected: (value) {}, ),
                    ChoiceChip(label: Text('Guniya'), selected: false),
                    ChoiceChip(label: Text('Nol (4 Nol)'), selected: false),
                  ],
                ),

                const SizedBox(height: 16),

                NotificationCard(
                  notification: NotificationItem(
                    icon: Icons.cloud,
                    mode: 'Online Mode',
                    title: "You are online. You are online. You are online. You are online. You are online. You are online. You are online. You are online. You are online. You are online. You are online.",
                    isOnline: true,
                  ),
                ),
                const SizedBox(height: 16,),

                MeasurementCardSection()

              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';

class MeasurementCardSection extends StatelessWidget {
  const MeasurementCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // দৈর্ঘ্য আইল কার্ড
        CalculatorInputFieldCard(
          lengthTitle: 'দৈর্ঘ্য আইল',
          items: [
            MeasurementInputFieldWithButton(
              isAddButton: true,
              hintText: 'দৈর্ঘ্য এর মাপ দিন, যেমন, ৬২',
              onPressed: () {
                // নতুন ইনপুট ফিল্ড যোগ করার লজিক
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        // প্রস্থ আইল কার্ড
        CalculatorInputFieldCard(
          lengthTitle: 'প্রস্থ আইল',
          items: [
            MeasurementInputFieldWithButton(
              isAddButton: false,
              hintText: 'উদাহরণঃ ৩০.৮',
              onPressed: () {
                // ডিলিট করার লজিক
              },
            ),
            const SizedBox(height: 12),
            MeasurementInputFieldWithButton(
              isAddButton: true,
              hintText: 'উদাহরণঃ ২৫.৫',
              onPressed: () {
                // নতুন ইনপুট ফিল্ড যোগ করার লজিক
              },
            ),
          ],
        ),
      ],
    );
  }
}
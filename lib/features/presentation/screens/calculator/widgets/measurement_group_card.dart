import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';

/// একটি মাপের কার্ড (যেমন "দৈর্ঘ্য") এবং তার সব ইনপুট ঘর।
///
/// শেষ ঘরের বাটন = নতুন ঘর যোগ; বাকিগুলোর বাটন = সেই ঘর মোছা।
class MeasurementGroupCard extends StatelessWidget {
  const MeasurementGroupCard({
    super.key,
    required this.group,
    required this.method,
    required this.onAdd,
    required this.onRemove,
  });

  final MeasurementInputGroup group;
  final MeasurementMethod method;
  final VoidCallback onAdd;

  /// মুছতে চাওয়া ঘরের index দিয়ে ডাকা হয়।
  final ValueChanged<int> onRemove;

  String get _unitLabel => method == MeasurementMethod.guniya
      ? appL10n.measureLink
      : method.shortLabel;

  @override
  Widget build(BuildContext context) {
    final lastIndex = group.inputs.length - 1;

    return CalculatorInputFieldCard(
      lengthTitle: '${group.displayTitle} ($_unitLabel)',
      items: [
        for (var i = 0; i <= lastIndex; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == lastIndex ? 0 : 12),
            child: MeasurementInputFieldWithButton(
              measurementMethod: method,
              input: group.inputs[i],
              isAddButton: i == lastIndex,
              onPressed: i == lastIndex ? onAdd : () => onRemove(i),
            ),
          ),
      ],
    );
  }
}

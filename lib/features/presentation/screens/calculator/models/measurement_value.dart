import 'package:digital_amin/core/constants/land_constants.dart';

import 'measurement_method.dart';

/// একটি মাপের সংখ্যাগত মান (কোনো UI নেই, তাই সেভ ও টেস্ট করা যায়)।
///
/// - ফিট: [primary] = ফুট, [secondary] = ইঞ্চি
/// - গুনিয়া (লিংক স্কেল): [primary] = লিংক, [inch] = বাড়তি ইঞ্চি ([secondary] ধরা হয় না)
/// - নল: [primary] = নল, [secondary] = হাত, [inch] = ইঞ্চি
class MeasurementValue {
  const MeasurementValue({
    this.primary = 0,
    this.secondary = 0,
    this.inch = 0,
  });

  factory MeasurementValue.fromJson(Map<String, dynamic> json) {
    return MeasurementValue(
      primary: (json['primary'] as num?)?.toDouble() ?? 0,
      secondary: (json['secondary'] as num?)?.toDouble() ?? 0,
      inch: (json['inch'] as num?)?.toDouble() ?? 0,
    );
  }

  final double primary;
  final double secondary;
  final double inch;

  bool get isEmpty => primary == 0 && secondary == 0 && inch == 0;

  /// মাপটিকে ফুটে রূপান্তর করে।
  double toFeet(MeasurementMethod method) {
    const inchesPerFoot = LandConstants.inchesPerFoot;
    return switch (method) {
      MeasurementMethod.feet => primary + secondary / inchesPerFoot,
      MeasurementMethod.guniya =>
        primary * LandConstants.feetPerGuniya + inch / inchesPerFoot,
      MeasurementMethod.nol =>
        primary * LandConstants.feetPerNol +
            secondary * LandConstants.feetPerHat +
            inch / inchesPerFoot,
    };
  }

  Map<String, dynamic> toJson() => {
        'primary': primary,
        'secondary': secondary,
        'inch': inch,
      };

  @override
  bool operator ==(Object other) =>
      other is MeasurementValue &&
      other.primary == primary &&
      other.secondary == secondary &&
      other.inch == inch;

  @override
  int get hashCode => Object.hash(primary, secondary, inch);
}

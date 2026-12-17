import 'package:digital_amin/core/l10n/app_l10n.dart';

enum MeasurementMethod { feet, guniya, nol }

extension MeasurementMethodExtension on MeasurementMethod {
  String get label {
    final l10n = appL10n;
    return switch (this) {
      MeasurementMethod.feet => l10n.methodFeet,
      MeasurementMethod.guniya => l10n.methodGuniya,
      MeasurementMethod.nol => l10n.methodNol,
    };
  }

  String get shortLabel {
    final l10n = appL10n;
    return switch (this) {
      MeasurementMethod.feet => l10n.methodFeet,
      MeasurementMethod.guniya => l10n.methodGuniya,
      MeasurementMethod.nol => l10n.methodNolShort,
    };
  }

  String get inputLabel {
    final l10n = appL10n;
    return switch (this) {
      MeasurementMethod.feet => l10n.methodInputFeet,
      MeasurementMethod.guniya => l10n.methodInputGuniya,
      MeasurementMethod.nol => l10n.methodInputNol,
    };
  }

  String get hintText {
    final l10n = appL10n;
    return switch (this) {
      MeasurementMethod.feet => l10n.methodHintFeet,
      MeasurementMethod.guniya => l10n.methodHintGuniya,
      MeasurementMethod.nol => l10n.methodHintNol,
    };
  }
}

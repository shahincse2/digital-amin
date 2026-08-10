enum MeasurementMethod {
  feet,
  guniya,
  nol,
  scale,
  kathi,
}

extension MeasurementMethodExtension on MeasurementMethod {
  String get label {
    switch (this) {
      case MeasurementMethod.feet:
        return 'Feet';

      case MeasurementMethod.guniya:
        return 'Guniya';

      case MeasurementMethod.nol:
        return 'Nol (4 Nol)';

      case MeasurementMethod.scale:
        return 'Scale';

      case MeasurementMethod.kathi:
        return 'Kathi (4 Kathi)';
    }
  }

  String get shortLabel {
    switch (this) {
      case MeasurementMethod.feet:
        return 'Feet';

      case MeasurementMethod.guniya:
        return 'Guniya';

      case MeasurementMethod.nol:
        return 'Nol';

      case MeasurementMethod.scale:
        return 'Scale';

      case MeasurementMethod.kathi:
        return 'Kathi';
    }
  }

  String get inputLabel {
    switch (this) {
      case MeasurementMethod.feet:
        return 'ফুট/ফিট এর মাপ';

      case MeasurementMethod.guniya:
        return 'গুনিয়া এর মাপ';

      case MeasurementMethod.nol:
        return 'নল এর মাপ';

      case MeasurementMethod.scale:
        return 'স্কেল এর মাপ';

      case MeasurementMethod.kathi:
        return 'কাঠি এর মাপ';
    }
  }

  String get hintText {
    switch (this) {
      case MeasurementMethod.feet:
        return 'উদাহরণঃ ৬২';

      case MeasurementMethod.guniya:
        return 'উদাহরণঃ ১০';

      case MeasurementMethod.nol:
        return 'উদাহরণঃ ২';

      case MeasurementMethod.scale:
        return 'উদাহরণঃ ৫';

      case MeasurementMethod.kathi:
        return 'উদাহরণঃ ৪';
    }
  }
}
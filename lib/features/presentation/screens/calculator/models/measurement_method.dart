enum MeasurementMethod {
  feet,
  guniya,
  nol,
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
    }
  }

  String get hintText {
    switch (this) {
      case MeasurementMethod.feet:
        return 'উদাহরণঃ ৬২';

      case MeasurementMethod.guniya:
        return 'উদাহরণঃ ৩.২';

      case MeasurementMethod.nol:
        return 'উদাহরণঃ ১০';
    }
  }
}
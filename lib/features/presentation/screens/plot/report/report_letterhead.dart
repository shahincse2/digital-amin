import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../amin_profile/models/amin_profile.dart';
import 'plot_report.dart';

/// আমিনের প্রোফাইল থেকে রিপোর্টের মাথার পরিচিতি বানায় (সব রিপোর্টে একই)।
abstract final class ReportLetterheadBuilder {
  static ReportLetterhead? from(AminProfile profile) {
    if (profile.isEmpty) return null;
    final l10n = appL10n;

    List<String> lines(List<(String, String)> fields) => [
      for (final field in fields)
        if (field.$2.trim().isNotEmpty) '${field.$1}: ${field.$2.trim()}',
    ];

    return ReportLetterhead(
      name: profile.name.trim(),
      leftLines: lines([
        (l10n.aminFatherName, profile.fatherName),
        (l10n.aminOffice, profile.officeName),
        (l10n.aminAddress, profile.address),
      ]),
      rightLines: lines([
        (l10n.aminLicenseNumber, profile.licenseNumber),
        (l10n.aminLicenseAuthority, profile.licenseAuthority),
        (l10n.aminMobile, profile.mobile.trim().localized),
      ]),
    );
  }
}

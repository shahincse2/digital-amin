/// রিপোর্টের একটি সারি। UI বা PDF থেকে স্বাধীন, তাই সহজে টেস্ট করা যায়।
class ReportRow {
  const ReportRow(this.label, this.value);

  /// উপশিরোনাম (যেমন "অংশ ১ - আয়তক্ষেত্র")। শুধু [label] দেখায়।
  const ReportRow.heading(this.label) : value = '';

  final String label;
  final String value;

  bool get isHeading => value.isEmpty;
}

/// শিরোনামসহ একদল সারি।
class ReportSection {
  const ReportSection(this.title, this.rows);

  final String title;
  final List<ReportRow> rows;
}

/// রিপোর্টের উপরে বড় করে দেখানোর একটি তথ্য (দাগ, খতিয়ান, জমির পরিমাণ)।
class ReportHighlight {
  const ReportHighlight(this.label, this.value, {this.unit = ''});

  final String label;
  final String value;

  /// যেমন "শতক"; না থাকলে ফাঁকা।
  final String unit;
}

/// প্রেস্ক্রিপশনের মতো পাতার মাথায় আমিনের পরিচিতি।
class ReportLetterhead {
  const ReportLetterhead({
    required this.name,
    required this.leftLines,
    required this.rightLines,
  });

  final String name;

  /// নামের নিচে বাম পাশের লাইন (পিতার নাম, অফিস, ঠিকানা)।
  final List<String> leftLines;

  /// ডান পাশের লাইন (লাইসেন্স, কর্তৃপক্ষ, মোবাইল)।
  final List<String> rightLines;
}

/// একটি প্লটের রিপোর্টের সব লেখা।
class PlotReport {
  const PlotReport({
    required this.title,
    required this.generatedOn,
    required this.owner,
    required this.highlights,
    required this.sections,
    required this.disclaimer,
    required this.appIntro,
    this.letterhead,
  });

  final String title;

  /// যেমন "তারিখ: ২৪/১২/২০২৬"।
  final String generatedOn;

  /// আমিনের তথ্য ফাঁকা হলে `null`।
  final ReportLetterhead? letterhead;

  /// মালিকের নাম; বড় বক্সের ঠিক উপরে মাঝখানে বসে।
  final ReportRow owner;

  /// দাগ, জমির পরিমাণ ও খতিয়ান (এই ক্রমে); মাঝেরটি সবচেয়ে বড় করে দেখানো হয়।
  final List<ReportHighlight> highlights;
  final List<ReportSection> sections;
  final String disclaimer;

  /// পাতার নিচে অ্যাপের পরিচিতি।
  final String appIntro;

  /// একই তথ্য সাধারণ লেখা হিসেবে (মেসেজে পাঠানোর জন্য)।
  String toText() {
    final buffer = StringBuffer();

    final head = letterhead;
    if (head != null) {
      buffer.writeln(head.name);
      for (final line in [...head.leftLines, ...head.rightLines]) {
        buffer.writeln(line);
      }
      buffer.writeln('————————');
    }

    buffer
      ..writeln(title)
      ..writeln(generatedOn)
      ..writeln()
      ..writeln('${owner.label}: ${owner.value}');
    for (final item in highlights) {
      buffer.writeln('${item.label}: ${item.value} ${item.unit}'.trim());
    }

    for (final section in sections) {
      buffer
        ..writeln()
        ..writeln('— ${section.title} —');
      for (final row in section.rows) {
        if (row.isHeading) {
          buffer.writeln(row.label);
        } else {
          buffer.writeln('${row.label}: ${row.value.replaceAll('\n', ', ')}');
        }
      }
    }

    buffer
      ..writeln()
      ..writeln(disclaimer)
      ..write(appIntro);
    return buffer.toString();
  }
}

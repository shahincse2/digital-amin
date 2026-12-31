import '../../partition/services/quad_geometry.dart';

/// রিপোর্টের একটি সারি। UI বা PDF থেকে স্বাধীন, তাই সহজে টেস্ট করা যায়।
class ReportRow {
  const ReportRow(this.label, this.value, {this.emphasizeFirstLine = false});

  /// উপশিরোনাম (যেমন "অংশ ১ - আয়তক্ষেত্র")। শুধু [label] দেখায়।
  const ReportRow.heading(this.label) : value = '', emphasizeFirstLine = false;

  final String label;
  final String value;

  /// `true` হলে [value]-র প্রথম লাইন PDF-এ বড়, মোটা ও গাঢ় রঙে দেখানো হয়।
  final bool emphasizeFirstLine;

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

/// ছবির একটি ঘর (যেমন বাটোয়ারার এক ভাগ)।
class ReportDrawingCell {
  const ReportDrawingCell({
    required this.title,
    required this.weight,
    this.lines = const [],
    this.cutLabel,
    this.isRemaining = false,
  });

  final String title;

  /// ছবিতে আপেক্ষিক মাপ (০–১; সব ঘরের যোগফল ১)।
  final double weight;

  /// ঘরের ভেতরের লেখা (ক্ষেত্রফল ইত্যাদি)।
  final List<String> lines;

  /// ঘরের পাশের মাপ (যেমন "১৭ ফুট"); না থাকলে `null`।
  final String? cutLabel;

  final bool isRemaining;
}

/// ট্রাপিজিয়াম/ত্রিভুজের ছবির তথ্য: উপর ও নিচের বাহু এবং প্রতিটির পিলারের দূরত্ব।
///
/// ঘরগুলো ([ReportDrawing.cells]) উপর-নিচের বাহুকে একই অনুপাতে কেটে বাঁ থেকে ডানে বসে।
class ReportTaper {
  const ReportTaper({
    required this.topLength,
    required this.bottomLength,
    this.topMarks = const [],
    this.bottomMarks = const [],
    this.topLabel,
    this.bottomLabel,
  });

  /// দুই বাহুর আপেক্ষিক মাপ (ফুট); ত্রিভুজের উপরের বাহু ০।
  final double topLength;
  final double bottomLength;

  /// প্রতিটি সীমার দূরত্বের লেখা (ঘর + ১টি); না থাকলে ফাঁকা।
  final List<String> topMarks;
  final List<String> bottomMarks;

  /// বাহুর শিরোনাম (যেমন "১ম বাহু: ৩৪ ফুট"); না থাকলে `null`।
  final String? topLabel;
  final String? bottomLabel;
}

/// চতুর্ভুজের ছবির তথ্য: আসল আকার, ভাগের সীমার অনুপাত, চার বাহুর লেখা ও কোণের অক্ষর।
class ReportQuad {
  const ReportQuad({
    required this.geometry,
    required this.boundaries,
    required this.sideLabels,
    required this.corners,
    this.note,
    this.diagonal,
    this.rotated = false,
    this.compass = const [],
  });

  final QuadGeometry geometry;

  /// ভাগের সীমার অনুপাত (০–১), ঘর + ১টি।
  final List<double> boundaries;

  /// ক–খ, খ–গ, গ–ঘ, ঘ–ক বাহুর লেখা।
  final List<String> sideLabels;

  /// কোণের অক্ষর (ক, খ, গ, ঘ)।
  final List<String> corners;

  /// কোন বাহু থেকে দূরত্ব গোনা হয় তার লেখা।
  final String? note;

  /// ইউজারের দেওয়া কর্ণ কোন দুই কোণের (সূচক ০–৩) মধ্যে; ছবিতে ড্যাশ রেখা। না থাকলে `null`।
  final (int, int)? diagonal;

  /// `true` হলে ভাগের রেখা খ–গ ও ক–ঘ বাহুর বিন্দু জোড়ে (ভাগ ক–খ/গ–ঘ থেকে শুরু)।
  final bool rotated;

  /// চার দিকের নাম (ক–খ, খ–গ, গ–ঘ, ঘ–ক বাহুর পাশে); না থাকলে ফাঁকা।
  final List<String> compass;
}

/// রিপোর্টের সঙ্গে আঁকা ছবি: পাশাপাশি বা উপর-নিচ সাজানো ঘর।
class ReportDrawing {
  const ReportDrawing({
    required this.cells,
    required this.isHorizontal,
    this.header,
    this.marks = const [],
    this.note,
    this.taper,
    this.quad,
  });

  /// `null` না হলে ছবি চতুর্ভুজ আকারে আঁকা হয়।
  final ReportQuad? quad;

  /// `null` না হলে ছবি ট্রাপিজিয়াম/ত্রিভুজ আকারে আঁকা হয় (তখন [marks], [note] ব্যবহার হয় না)।
  final ReportTaper? taper;

  final List<ReportDrawingCell> cells;

  /// `true` হলে ঘরগুলো বাঁ থেকে ডানে, নইলে উপর থেকে নিচে।
  final bool isHorizontal;

  /// ছবির উপরের লেখা (যেমন "প্রস্থ ১৫ ফুট (ঠিক থাকবে)")।
  final String? header;

  /// ঘরের সীমায় সীমায় দূরত্বের লেখা (পিলারের জায়গা); ফাঁকা বা `cells.length + 1`টি।
  final List<String> marks;

  /// ছবির নিচের ছোট ব্যাখ্যা।
  final String? note;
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
    this.drawing,
    this.subtitle,
  });

  final String title;

  /// শিরোনামের বারের মাঝখানের ছোট লেখা (যেমন "অংশীদার: ৫ জন"); না থাকলে `null`।
  final String? subtitle;

  /// যেমন "তারিখ: ২৪/১২/২০২৬"।
  final String generatedOn;

  /// আমিনের তথ্য ফাঁকা হলে `null`।
  final ReportLetterhead? letterhead;

  /// প্রথম পাতায় বক্সের নিচে আঁকা ছবি; না থাকলে `null`।
  final ReportDrawing? drawing;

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

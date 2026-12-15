import '../models/land_shape.dart';
import '../models/measurement_input_group.dart';

/// জমির আকৃতি ও মোড অনুযায়ী কোন কোন মাপের ঘর (group) লাগবে তা ঠিক করে।
///
/// UI ছাড়া, তাই সহজে টেস্ট করা যায়। প্রতিবার নতুন group (নতুন controller) তৈরি হয়;
/// পুরোনোগুলো dispose করার দায়িত্ব কলকারীর।
abstract final class MeasurementGroupFactory {
  /// [shape]-এর জন্য group তালিকা।
  ///
  /// - [detailedRectangle]: আয়তক্ষেত্রে "৪ বাহু + কর্ণ" মোড
  /// - [heronTriangle]: ত্রিভুজে "৩ বাহু" মোড
  /// - [polygonTriangles]: বহুভুজকে কয়টি ত্রিভুজে ভাগ করা হয়েছে
  static List<MeasurementInputGroup> create(
    LandShape shape, {
    bool detailedRectangle = false,
    bool heronTriangle = false,
    int polygonTriangles = 1,
  }) {
    return switch (shape) {
      LandShape.rectangle => _titles(
        detailedRectangle
            ? ['উত্তর আইল', 'পূর্ব আইল', 'দক্ষিণ আইল', 'পশ্চিম আইল', 'কর্ণ']
            : ['দৈর্ঘ্য', 'প্রস্থ'],
      ),
      LandShape.square => _titles(['এক পাশ']),
      LandShape.triangle => _titles(
        heronTriangle
            ? ['বাহু ১', 'বাহু ২', 'বাহু ৩']
            : ['ভূমি', 'উচ্চতা'],
      ),
      LandShape.trapezium => _titles([
        'প্রথম সমান্তরাল বাহু',
        'দ্বিতীয় সমান্তরাল বাহু',
        'উচ্চতা',
      ]),
      LandShape.circle => _titles(['ব্যাসার্ধ']),
      LandShape.polygon => [
        for (var t = 1; t <= polygonTriangles; t++) ...polygonTriangle(t),
      ],
    };
  }

  /// বহুভুজের [number] নম্বর ত্রিভুজের ৩টি বাহুর group।
  static List<MeasurementInputGroup> polygonTriangle(int number) {
    return _titles([
      for (var side = 1; side <= 3; side++) 'ত্রিভুজ $number — বাহু $side',
    ]);
  }

  static List<MeasurementInputGroup> _titles(List<String> titles) => [
    for (final title in titles) MeasurementInputGroup(title: title),
  ];
}

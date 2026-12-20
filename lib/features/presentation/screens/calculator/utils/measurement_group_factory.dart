import '../models/group_title.dart';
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
            ? [
                GroupTitle.north,
                GroupTitle.east,
                GroupTitle.south,
                GroupTitle.west,
                GroupTitle.diagonal,
              ]
            : [GroupTitle.length, GroupTitle.width],
      ),
      LandShape.square => _titles([GroupTitle.side]),
      LandShape.triangle => _titles(
        heronTriangle
            ? [GroupTitle.side1, GroupTitle.side2, GroupTitle.side3]
            : [GroupTitle.base, GroupTitle.height],
      ),
      LandShape.trapezium => _titles([
        GroupTitle.parallel1,
        GroupTitle.parallel2,
        GroupTitle.height,
      ]),
      LandShape.circle => _titles([GroupTitle.radius]),
      LandShape.polygon => [
        for (var t = 1; t <= polygonTriangles; t++) ...polygonTriangle(t),
      ],
    };
  }

  /// বহুভুজের [number] নম্বর ত্রিভুজের ৩টি বাহুর group।
  static List<MeasurementInputGroup> polygonTriangle(int number) {
    return _titles([
      for (var side = 1; side <= 3; side++)
        GroupTitle.triangleSide(number, side),
    ]);
  }

  /// আকৃতি বা মোড বদলালে নতুন ঘর [title] আগের কোন কোন ঘরের মাপ নিতে পারে (অগ্রাধিকার ক্রমে)।
  ///
  /// যেমন আয়তক্ষেত্র থেকে ত্রিভুজে গেলে দৈর্ঘ্য → ভূমি, প্রস্থ → উচ্চতা।
  static List<String> carryOverSources(String title) => switch (title) {
    GroupTitle.length => [
      GroupTitle.length,
      GroupTitle.north,
      GroupTitle.base,
      GroupTitle.side,
      GroupTitle.parallel1,
    ],
    GroupTitle.width => [GroupTitle.width, GroupTitle.east, GroupTitle.height],
    GroupTitle.north => [
      GroupTitle.north,
      GroupTitle.length,
      GroupTitle.base,
      GroupTitle.side,
      GroupTitle.parallel1,
    ],
    GroupTitle.east => [GroupTitle.east, GroupTitle.width, GroupTitle.height],
    GroupTitle.south => [GroupTitle.south, GroupTitle.length],
    GroupTitle.west => [GroupTitle.west, GroupTitle.width],
    GroupTitle.side => [GroupTitle.side, GroupTitle.length, GroupTitle.north],
    GroupTitle.base => [
      GroupTitle.base,
      GroupTitle.length,
      GroupTitle.north,
      GroupTitle.side,
      GroupTitle.parallel1,
    ],
    GroupTitle.height => [GroupTitle.height, GroupTitle.width, GroupTitle.east],
    GroupTitle.parallel1 => [
      GroupTitle.parallel1,
      GroupTitle.length,
      GroupTitle.north,
      GroupTitle.base,
      GroupTitle.side,
    ],
    GroupTitle.parallel2 => [GroupTitle.parallel2, GroupTitle.south],
    _ => [title],
  };

  static List<MeasurementInputGroup> _titles(List<String> titles) => [
    for (final title in titles) MeasurementInputGroup(title: title),
  ];
}

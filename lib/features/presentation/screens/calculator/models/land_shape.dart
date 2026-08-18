enum LandShape {
  rectangle,
  square,
  triangle,
  trapezium,
  circle,
  polygon;

  String get label {
    switch (this) {
      case LandShape.rectangle:
        return 'আয়তক্ষেত্র';
      case LandShape.square:
        return 'বর্গক্ষেত্র';
      case LandShape.triangle:
        return 'ত্রিভুজ';
      case LandShape.trapezium:
        return 'ট্রাপিজিয়াম';
      case LandShape.circle:
        return 'বৃত্ত';
      case LandShape.polygon:
        return 'অনিয়মিত/বহুভুজ';
    }
  }
}

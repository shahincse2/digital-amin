/// খাতার এক লাইন। [isResult] true হলে উত্তরের লাইন (মোটা করে দেখায়)।
class WorkLine {
  const WorkLine(this.text, {this.isResult = false});

  final String text;
  final bool isResult;
}

/// খাতার এক ধাপ: একটি শিরোনাম আর তার নিচে কয়েক লাইন।
class WorkStep {
  const WorkStep({required this.title, required this.lines});

  final String title;
  final List<WorkLine> lines;
}

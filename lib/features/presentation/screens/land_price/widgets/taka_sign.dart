import 'package:flutter/material.dart';

/// বাংলাদেশি টাকার চিহ্ন (৳), আইকনের জায়গায় বসানোর জন্য।
/// ফন্ট বড় করলে নিজে বড় হয় না, [size] স্থির; আসল লেখা পাশে আলাদা থাকে।
class TakaSign extends StatelessWidget {
  const TakaSign({super.key, required this.color, this.size = 22});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Text(
        '৳',
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
          height: 1,
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// বর্তমান সময় দেয় এমন ফাংশন।
typedef Now = DateTime Function();

/// অ্যাপের "এখনকার সময়"। কোডে সরাসরি `DateTime.now()` না লিখে এটা পড়া হয়,
/// যাতে টেস্টে সময় ঠিক করে দেওয়া যায় (`clockProvider.overrideWithValue(...)`)।
final clockProvider = Provider<Now>((ref) => DateTime.now);

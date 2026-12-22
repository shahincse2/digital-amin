import 'package:flutter/foundation.dart';

/// "মোট জমি থেকে মাপ" চালানোর ফল।
enum FillStatus {
  /// কিছু করার নেই (মোট জমি বা মাপ এখনও আসেনি)।
  idle,

  /// একটি ঘর ভরা হয়েছে।
  filled,

  /// মাপগুলো দিয়ে মোট জমির সাথে মেলে না।
  noFit,

  /// বাহুগুলো দিয়ে সর্বোচ্চ যে ক্ষেত্রফল হয়, মোট জমি তার চেয়ে বেশি।
  tooLarge,

  /// বাহুগুলো দিয়ে সর্বনিম্ন যে ক্ষেত্রফল হয়, মোট জমি তার চেয়ে কম।
  tooSmall,

  /// ঘর ভরা হয়েছে, কিন্তু বাহুগুলো দিয়ে সর্বোচ্চ ক্ষেত্রফল জমির চেয়ে বেশি, তাই আকার বাঁকা ধরা হয়েছে।
  skewed,
}

@immutable
class FillOutcome {
  const FillOutcome(this.status, {this.limitSquareFeet, this.targetSquareFeet});

  static const idle = FillOutcome(FillStatus.idle);

  final FillStatus status;

  /// [FillStatus.tooLarge] ও [FillStatus.skewed]-এ সর্বোচ্চ এবং [FillStatus.tooSmall]-এ সর্বনিম্ন সম্ভব ক্ষেত্রফল (বর্গফুট)।
  final double? limitSquareFeet;

  /// [FillStatus.skewed]-এ যে অংশের ঘর ভরা হলো তার জমি (বর্গফুট)।
  final double? targetSquareFeet;

  /// ইউজারকে সতর্কবার্তা দেখানোর মতো অবস্থা কি না।
  bool get hasIssue => status != FillStatus.idle && status != FillStatus.filled;

  @override
  bool operator ==(Object other) =>
      other is FillOutcome &&
      other.status == status &&
      other.limitSquareFeet == limitSquareFeet &&
      other.targetSquareFeet == targetSquareFeet;

  @override
  int get hashCode => Object.hash(status, limitSquareFeet, targetSquareFeet);
}

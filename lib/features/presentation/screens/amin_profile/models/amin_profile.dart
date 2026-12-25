import 'package:digital_amin/core/storage/json_fields.dart';

/// যে আমিন অ্যাপ ব্যবহার করছেন তাঁর তথ্য। PDF রিপোর্টে "প্রস্তুতকারক" হিসেবে ছাপা হয়।
///
/// সব ঘর লেখা (String)। অফিসের নাম ও লাইসেন্স কর্তৃপক্ষ ছাড়া বাকিগুলো সেভের সময় লাগে।
class AminProfile {
  const AminProfile({
    this.name = '',
    this.fatherName = '',
    this.mobile = '',
    this.officeName = '',
    this.address = '',
    this.licenseNumber = '',
    this.licenseAuthority = '',
  });

  factory AminProfile.fromJson(Map<String, dynamic> json) => AminProfile(
    name: json.optString('name') ?? '',
    fatherName: json.optString('fatherName') ?? '',
    mobile: json.optString('mobile') ?? '',
    officeName: json.optString('officeName') ?? '',
    address: json.optString('address') ?? '',
    licenseNumber: json.optString('licenseNumber') ?? '',
    licenseAuthority: json.optString('licenseAuthority') ?? '',
  );

  final String name;
  final String fatherName;

  /// ইংরেজি অঙ্কে সেভ হয় (দেখানোর সময় ভাষা অনুযায়ী বদলায়)।
  final String mobile;

  /// অফিস বা প্রতিষ্ঠানের নাম।
  final String officeName;
  final String address;

  /// লাইসেন্স বা নিবন্ধন নম্বর।
  final String licenseNumber;

  /// লাইসেন্স যে কর্তৃপক্ষ দিয়েছে (যেমন জেলা প্রশাসক কার্যালয়)।
  final String licenseAuthority;

  /// নামই না থাকলে প্রোফাইল "দেওয়া হয়নি" ধরা হয়।
  bool get isEmpty => name.trim().isEmpty;

  /// বাধ্যতামূলক পাঁচটি ঘর (নাম, পিতার নাম, মোবাইল, ঠিকানা, লাইসেন্স নম্বর) ভরা আছে কি না।
  bool get isComplete =>
      name.trim().isNotEmpty &&
      fatherName.trim().isNotEmpty &&
      mobile.trim().isNotEmpty &&
      address.trim().isNotEmpty &&
      licenseNumber.trim().isNotEmpty;

  Map<String, dynamic> toJson() => {
    'name': name,
    'fatherName': fatherName,
    'mobile': mobile,
    'officeName': officeName,
    'address': address,
    'licenseNumber': licenseNumber,
    'licenseAuthority': licenseAuthority,
  };

  @override
  bool operator ==(Object other) =>
      other is AminProfile &&
      other.name == name &&
      other.fatherName == fatherName &&
      other.mobile == mobile &&
      other.officeName == officeName &&
      other.address == address &&
      other.licenseNumber == licenseNumber &&
      other.licenseAuthority == licenseAuthority;

  @override
  int get hashCode => Object.hash(
    name,
    fatherName,
    mobile,
    officeName,
    address,
    licenseNumber,
    licenseAuthority,
  );
}

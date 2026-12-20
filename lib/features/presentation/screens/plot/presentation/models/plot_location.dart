import '../../data/bangladesh_location_data.dart';

T? _find<T>(Iterable<T> items, bool Function(T item) test) {
  for (final item in items) {
    if (test(item)) return item;
  }
  return null;
}

/// প্লটের প্রশাসনিক অবস্থান: বিভাগ → জেলা → উপজেলা → ইউনিয়ন → মৌজা।
///
/// অপরিবর্তনীয় (immutable)। উপরের ধাপ বদলালে নিচের ধাপগুলো নিজে থেকেই
/// খালি হয়ে যায়। ড্রপডাউন চেনে `id` দিয়ে, প্লটে সেভ হয় বাংলা নাম।
class PlotLocation {
  const PlotLocation({
    this.divisionId,
    this.districtId,
    this.upazilaId,
    this.unionId,
    this.division,
    this.district,
    this.upazila,
    this.union,
    this.mouza,
  });

  final String? divisionId;
  final String? districtId;
  final String? upazilaId;
  final String? unionId;

  final String? division;
  final String? district;
  final String? upazila;
  final String? union;
  final String? mouza;

  /// সেভ করা নাম থেকে অবস্থান ফিরিয়ে আনে। যে ধাপ পর্যন্ত নাম মেলে, সেই
  /// ধাপ পর্যন্ত `id` বসে; নামগুলো যেমন ছিল তেমনই থাকে।
  factory PlotLocation.fromNames({
    String? division,
    String? district,
    String? upazila,
    String? union,
    String? mouza,
  }) {
    final d = _find(
      BangladeshLocationData.divisions,
      (i) => i.bnName == division,
    );
    final dist = d == null
        ? null
        : _find(
            BangladeshLocationData.districts(d.id),
            (i) => i.bnName == district,
          );
    final up = dist == null
        ? null
        : _find(
            BangladeshLocationData.upazilas(dist.id),
            (i) => i.bnName == upazila,
          );
    final un = up == null
        ? null
        : _find(BangladeshLocationData.unions(up.id), (i) => i.bnName == union);

    return PlotLocation(
      divisionId: d?.id,
      districtId: dist?.id,
      upazilaId: up?.id,
      unionId: un?.id,
      division: division,
      district: district,
      upazila: upazila,
      union: union,
      mouza: mouza,
    );
  }

  PlotLocation selectDivision(String id) {
    final item = _find(BangladeshLocationData.divisions, (i) => i.id == id);
    if (item == null) return this;
    return PlotLocation(divisionId: item.id, division: item.bnName);
  }

  PlotLocation selectDistrict(String id) {
    final parent = divisionId;
    if (parent == null) return this;
    final item = _find(
      BangladeshLocationData.districts(parent),
      (i) => i.id == id,
    );
    if (item == null) return this;
    return PlotLocation(
      divisionId: divisionId,
      division: division,
      districtId: item.id,
      district: item.bnName,
    );
  }

  PlotLocation selectUpazila(String id) {
    final parent = districtId;
    if (parent == null) return this;
    final item = _find(
      BangladeshLocationData.upazilas(parent),
      (i) => i.id == id,
    );
    if (item == null) return this;
    return PlotLocation(
      divisionId: divisionId,
      division: division,
      districtId: districtId,
      district: district,
      upazilaId: item.id,
      upazila: item.bnName,
    );
  }

  PlotLocation selectUnion(String id) {
    final parent = upazilaId;
    if (parent == null) return this;
    final item = _find(
      BangladeshLocationData.unions(parent),
      (i) => i.id == id,
    );
    if (item == null) return this;
    return PlotLocation(
      divisionId: divisionId,
      division: division,
      districtId: districtId,
      district: district,
      upazilaId: upazilaId,
      upazila: upazila,
      unionId: item.id,
      union: item.bnName,
    );
  }

  PlotLocation withMouza(String? value) {
    return PlotLocation(
      divisionId: divisionId,
      districtId: districtId,
      upazilaId: upazilaId,
      unionId: unionId,
      division: division,
      district: district,
      upazila: upazila,
      union: union,
      mouza: value,
    );
  }
}

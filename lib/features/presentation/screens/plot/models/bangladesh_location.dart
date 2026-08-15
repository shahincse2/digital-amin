class BangladeshDivision {
  const BangladeshDivision({
    required this.id,
    required this.name,
    required this.bnName,
    required this.url,
  });

  final String id;
  final String name;
  final String bnName;
  final String url;

  factory BangladeshDivision.fromJson(Map<String, dynamic> json,) {
    return BangladeshDivision(
      id: json['id'].toString(),
      name: json['name']?.toString() ?? '',
      bnName: json['bn_name']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}

class BangladeshDistrict {
  const BangladeshDistrict({
    required this.id,
    required this.divisionId,
    required this.name,
    required this.bnName,
    required this.lat,
    required this.lon,
    required this.url,
  });

  final String id;
  final String divisionId;
  final String name;
  final String bnName;
  final String lat;
  final String lon;
  final String url;

  factory BangladeshDistrict.fromJson(Map<String, dynamic> json,) {
    return BangladeshDistrict(
      id: json['id'].toString(),
      divisionId: json['division_id'].toString(),
      name: json['name']?.toString() ?? '',
      bnName: json['bn_name']?.toString() ?? '',
      lat: json['lat']?.toString() ?? '',
      lon: json['lon']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}

class BangladeshUpazila {
  const BangladeshUpazila({
    required this.id,
    required this.districtId,
    required this.name,
    required this.bnName,
    required this.url,
  });

  final String id;
  final String districtId;
  final String name;
  final String bnName;
  final String url;

  factory BangladeshUpazila.fromJson(Map<String, dynamic> json,) {
    return BangladeshUpazila(
      id: json['id'].toString(),
      districtId: json['district_id'].toString(),
      name: json['name']?.toString() ?? '',
      bnName: json['bn_name']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}

class BangladeshUnion {
  const BangladeshUnion({
    required this.id,
    required this.upazillaId,
    required this.name,
    required this.bnName,
    required this.url,
  });

  final String id;
  final String upazillaId;
  final String name;
  final String bnName;
  final String url;

  factory BangladeshUnion.fromJson(Map<String, dynamic> json,) {
    return BangladeshUnion(
      id: json['id'].toString(),
      upazillaId: json['upazilla_id'].toString(),
      name: json['name']?.toString() ?? '',
      bnName: json['bn_name']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}
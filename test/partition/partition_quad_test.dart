import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/partition/data/partition_json.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_record.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_shape.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_side.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/quad_start.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/partition_service.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/quad_geometry.dart';
import 'package:flutter_test/flutter_test.dart';

/// ক(0,0) খ(40,0) গ(30,30) ঘ(0,20): বাহু সমান্তরাল নয়, ক্ষেত্রফল ৯০০।
QuadGeometry _uneven() => QuadGeometry.of(
  ab: 40,
  bc: 31.622776601683793,
  cd: 31.622776601683793,
  da: 20,
  diagonal: 42.42640687119285,
);

void main() {
  group('QuadGeometry', () {
    test(
      'ক-খ ও ঘ-গ সমান্তরাল হলে ক্ষেত্রফল অনুপাতের সঙ্গে সরলরেখায় বাড়ে',
      () {
        // ক(0,0) খ(40,0) গ(30,20) ঘ(10,20), ক্ষেত্রফল ৬০০।
        final g = QuadGeometry.of(
          ab: 40,
          bc: 22.360679774997898,
          cd: 20,
          da: 22.360679774997898,
          diagonal: 36.05551275463989,
        );

        expect(g.areaSquareFeet, closeTo(600, 1e-6));
        expect(g.tAtFraction(0.25), closeTo(0.25, 1e-9));
        expect(g.cutLength(0.5), closeTo(20, 1e-9));
      },
    );

    test(
      'সমান্তরাল নয়: ঠিক ক্ষেত্রফল কাটে, কাটা রেখা দুই বাহুর মাঝে বদলায়',
      () {
        final g = _uneven();

        expect(g.areaSquareFeet, closeTo(900, 1e-6));
        expect(g.bc, closeTo(31.6228, 1e-3));
        for (final f in [0.1, 0.3, 0.5, 0.9]) {
          final t = g.tAtFraction(f);
          expect(g.areaUpTo(t), closeTo(f * 900, 1e-6));
        }
        expect(g.cutLength(0), closeTo(20, 1e-9));
        expect(g.cutLength(1), closeTo(g.bc, 1e-9));
        expect(g.tAtFraction(0), 0);
        expect(g.tAtFraction(1), closeTo(1, 1e-9));
      },
    );

    test('খ–ঘ কর্ণ থেকে ক–গ কর্ণ বের হয়, আর ফল একই', () {
      final g = _uneven();
      // ক(0,0) খ(40,0) গ(30,30) ঘ(0,20): খ–ঘ = ৪৪.৭২১৩৫৯৫৫
      const bd = 44.721359549995796;

      final ac = QuadGeometry.acFromBd(
        ab: 40,
        bc: 31.622776601683793,
        cd: 31.622776601683793,
        da: 20,
        bd: bd,
      );
      expect(ac, closeTo(42.42640687119285, 1e-6));
      expect(g.otherDiagonal, closeTo(bd, 1e-6));

      const service = PartitionService();
      final withAc = service.splitQuadrilateral(
        totalSquareFeet: 900,
        shareSquareFeet: [300, 300],
        ab: 40,
        bc: 31.622776601683793,
        cd: 31.622776601683793,
        da: 20,
        diagonal: 42.42640687119285,
      );
      final withBd = service.splitQuadrilateral(
        totalSquareFeet: 900,
        shareSquareFeet: [300, 300],
        ab: 40,
        bc: 31.622776601683793,
        cd: 31.622776601683793,
        da: 20,
        diagonal: bd,
        diagonalIsBd: true,
      );
      expect(withBd.quadDiagonalIsBd, isTrue);
      expect(
        withBd.shares.first.endFeet,
        closeTo(withAc.shares.first.endFeet!, 1e-6),
      );
    });

    test('অসম্ভব মাপে ArgumentError', () {
      expect(
        () => QuadGeometry.of(ab: 10, bc: 10, cd: 10, da: 10, diagonal: 30),
        throwsArgumentError,
      );
      expect(
        () => QuadGeometry.of(ab: 0, bc: 10, cd: 10, da: 10, diagonal: 10),
        throwsArgumentError,
      );
    });

    test('উত্তল নয় (ভেতরে ঢোকা কোণ) এমন আকারে ArgumentError', () {
      expect(
        () => QuadGeometry.of(
          ab: 40,
          bc: 31.622776601683793,
          cd: 31.622776601683793,
          da: 40,
          diagonal: 14.142135623730951,
        ),
        throwsArgumentError,
      );
    });
  });

  group('PartitionService.splitQuadrilateral', () {
    test('ভাগগুলো পুরো বাহু ঢাকে এবং শেষ কাটা রেখা খ-গ বাহুর সমান', () {
      final result = const PartitionService().splitQuadrilateral(
        totalSquareFeet: 900,
        shareSquareFeet: [300, 300, 300],
        ab: 40,
        bc: 31.622776601683793,
        cd: 31.622776601683793,
        da: 20,
        diagonal: 42.42640687119285,
      );

      expect(result.shape, PartitionShape.quadrilateral);
      expect(result.isBalanced, isTrue);
      expect(result.shares.first.startFeet, 0);
      expect(result.shares.last.endFeet, closeTo(40, 1e-6));
      expect(result.shares.last.endBFeet, closeTo(31.6228, 1e-3));
      expect(result.shares.last.endLineFeet, closeTo(31.6228, 1e-3));
      final sum = result.shares.fold<double>(0, (s, e) => s + e.lengthFeet!);
      expect(sum, closeTo(40, 1e-6));
      // ১ম বাহুতে সমান ক্ষেত্রফল হলেও সমান দৈর্ঘ্য নয়।
      expect(result.shares[0].lengthFeet, isNot(result.shares[2].lengthFeet));
    });

    test('বাকি জমি থাকলে শেষ ভাগ ১-এর কম অনুপাতে থামে', () {
      final result = const PartitionService().splitQuadrilateral(
        totalSquareFeet: 900,
        shareSquareFeet: [450],
        ab: 40,
        bc: 31.622776601683793,
        cd: 31.622776601683793,
        da: 20,
        diagonal: 42.42640687119285,
      );

      expect(result.remainingSquareFeet, closeTo(450, 1e-9));
      expect(result.shares.single.endFraction, lessThan(1));
    });

    test(
      'গ–ঘ বাহুতে শুরু (খ–গ প্রান্ত থেকে) করলে প্রথম ভাগ ওই দিকে, ক্ষেত্রফল ঠিক',
      () {
        const service = PartitionService();
        final fromAd = service.splitQuadrilateral(
          totalSquareFeet: 900,
          shareSquareFeet: [300, 600],
          ab: 40,
          bc: 31.622776601683793,
          cd: 31.622776601683793,
          da: 20,
          diagonal: 42.42640687119285,
        );
        final fromBc = service.splitQuadrilateral(
          totalSquareFeet: 900,
          shareSquareFeet: [300, 600],
          ab: 40,
          bc: 31.622776601683793,
          cd: 31.622776601683793,
          da: 20,
          diagonal: 42.42640687119285,
          start: QuadStart.cd,
        );

        expect(fromBc.quadStart, QuadStart.cd);
        // ক–ঘ বাহু ছোট (২০), খ–গ বড় (৩১.৬); তাই একই ক্ষেত্রফলে খ–গ দিকের ফালি ক–খ বাহুতে ছোট।
        expect(
          fromBc.shares.first.lengthFeet!,
          lessThan(fromAd.shares.first.lengthFeet!),
        );
        // দূরত্ব খ থেকে মাপা: ২য় ভাগ শেষ হয় ৪০ ফুটে।
        expect(fromBc.shares.last.endFeet, closeTo(40, 1e-6));
        expect(fromBc.shares.first.startFeet, closeTo(0, 1e-9));
        // প্রথম ভাগের শেষের কাটা রেখা: ক–ঘ থেকে মাপা অনুপাতে (১ − u)।
        final u = fromBc.shares.first.endFraction!;
        expect(
          fromBc.shares.first.endLineFeet,
          isNot(fromAd.shares.first.endLineFeet),
        );
        expect(u, greaterThan(0));
      },
    );

    test('চার বাহুর যেকোনো একটি থেকে শুরু করলে প্রতিটি ভাগের ক্ষেত্রফল ঠিক', () {
      // ক(0,0) খ(40,0) গ(30,30) ঘ(0,20)
      final base = _uneven();
      // শুরুর বাহু অনুযায়ী ঘোরানো আকার; কর্ণ খ–ঘ আকার থেকেই।
      final rotated = QuadGeometry.of(
        ab: base.bc,
        bc: base.dc,
        cd: base.da,
        da: base.ab,
        diagonal: base.otherDiagonal,
      );
      expect(rotated.areaSquareFeet, closeTo(900, 1e-6));

      for (final start in QuadStart.values) {
        final result = const PartitionService().splitQuadrilateral(
          totalSquareFeet: 900,
          shareSquareFeet: [200, 300, 250],
          ab: 40,
          bc: 31.622776601683793,
          cd: 31.622776601683793,
          da: 20,
          diagonal: 42.42640687119285,
          start: start,
        );
        final g = start.isRotated ? rotated : base;

        expect(result.quadStart, start);
        expect(result.shares.first.startFeet, closeTo(0, 1e-9));
        // ক্ষেত্রফল: শুরুর দিক থেকে মাপা অনুপাত u; উল্টো মাথা হলে ক্ষেত্রফল ১ − u অংশ বাদ।
        var cum = 0.0;
        for (final share in result.shares) {
          cum += share.squareFeet;
          final u = share.endFraction!;
          final t = start.isReversed ? 1 - u : u;
          final fromStart = start.isReversed
              ? g.areaSquareFeet - g.areaUpTo(t)
              : g.areaUpTo(t);
          expect(fromStart, closeTo(cum, 1e-6), reason: '$start');
        }
        // প্রথম বাহু: ঘোরানো না হলে ক–খ (৪০), হলে খ–গ।
        expect(result.sideAFeet, closeTo(start.isRotated ? 31.6228 : 40, 1e-3));
      }
    });

    test('বাহুর অন্য মাথা থেকে শুরু (flip) করলে উল্টো দিক থেকে ভাগ হয়', () {
      List<double> lengths(QuadStart start, {required bool flip}) => [
        for (final share
            in const PartitionService()
                .splitQuadrilateral(
                  totalSquareFeet: 900,
                  shareSquareFeet: [200, 300, 250],
                  ab: 40,
                  bc: 31.622776601683793,
                  cd: 31.622776601683793,
                  da: 20,
                  diagonal: 42.42640687119285,
                  start: start,
                  flip: flip,
                )
                .shares)
          share.lengthFeet!,
      ];

      // ক–খ বাহুতে খ থেকে শুরু = গ–ঘ বাহুতে গ থেকে শুরু (একই জোড়া রেখা, একই দিক)।
      final abFlip = lengths(QuadStart.ab, flip: true);
      final cd = lengths(QuadStart.cd, flip: false);
      final ab = lengths(QuadStart.ab, flip: false);
      final cdFlip = lengths(QuadStart.cd, flip: true);
      for (var i = 0; i < ab.length; i++) {
        expect(abFlip[i], closeTo(cd[i], 1e-9));
        expect(cdFlip[i], closeTo(ab[i], 1e-9));
      }
      expect(QuadStart.ab.startCorner(flip: false), 0);
      expect(QuadStart.ab.startCorner(flip: true), 1);
      expect(QuadStart.da.startCorner(flip: false), 3);
      expect(QuadStart.da.startCorner(flip: true), 0);
    });

    test('অসম্ভব মাপে ArgumentError', () {
      expect(
        () => const PartitionService().splitQuadrilateral(
          totalSquareFeet: 100,
          shareSquareFeet: [50],
          ab: 10,
          bc: 10,
          cd: 10,
          da: 10,
          diagonal: 30,
        ),
        throwsArgumentError,
      );
    });
  });

  group('সেভ করা রেকর্ড', () {
    test('চতুর্ভুজের পাঁচ মাপ JSON-এ লিখে পড়লে ফেরে', () {
      final record = PartitionRecord(
        id: 'q',
        createdAt: DateTime.utc(2026, 12, 30),
        totalValue: 5,
        totalUnit: LandUnit.shotok,
        side: PartitionSide.width,
        shares: const [PartitionShareInput(2, LandUnit.shotok)],
        shape: PartitionShape.quadrilateral,
        sideAFeet: 40,
        sideBFeet: 31,
        sideCFeet: 32,
        sideDFeet: 20,
        diagonalFeet: 42,
        quadStart: QuadStart.cd,
        quadFlip: true,
        diagonalIsBd: true,
      );

      final back = partitionFromJson(partitionToJson(record));
      expect(back.shape, PartitionShape.quadrilateral);
      expect(back.sideAFeet, 40);
      expect(back.sideBFeet, 31);
      expect(back.sideCFeet, 32);
      expect(back.sideDFeet, 20);
      expect(back.diagonalFeet, 42);
      expect(back.quadStart, QuadStart.cd);
      expect(back.quadFlip, isTrue);
      expect(back.diagonalIsBd, isTrue);
    });

    test('পুরোনো রেকর্ডে নতুন মাপ না থাকলে null', () {
      final json = partitionToJson(
        PartitionRecord(
          id: 'o',
          createdAt: DateTime.utc(2026),
          totalValue: 1,
          totalUnit: LandUnit.shotok,
          side: PartitionSide.width,
          shares: const [PartitionShareInput(1, LandUnit.shotok)],
        ),
      )..removeWhere((k, _) => k == 'sideCFeet' || k == 'diagonalFeet');

      final back = partitionFromJson(json);
      expect(back.sideCFeet, isNull);
      expect(back.diagonalFeet, isNull);
    });
  });
}

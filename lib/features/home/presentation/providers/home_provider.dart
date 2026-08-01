import 'package:digital_amin/core/core.dart';
import 'package:flutter/material.dart';

import '../../domain/models/home_feature.dart';

class HomeProvider extends BaseProvider {

  String _userName = 'Guest';
  int _savedRecords = 0;
  String _appVersion = '1.0.0';

  String get userName => _userName;
  int get savedRecords => _savedRecords;
  String get appVersion => _appVersion;

  List<HomeFeature> get features => [

    HomeFeature(
      title: 'Calculator',
      icon: Icons.calculate_outlined,
      onTap: () {
        // TODO
      },
    ),

    HomeFeature(
      title: 'Converter',
      icon: Icons.swap_horiz_rounded,
      onTap: () {
        // TODO
      },
    ),

    HomeFeature(
      title: 'Saved Records',
      icon: Icons.bookmark_outline_rounded,
      onTap: () {
        // TODO
      },
    ),

    HomeFeature(
      title: 'Search',
      icon: Icons.search_rounded,
      onTap: () {
        // TODO
      },
    ),
  ];

  Future<void> loadDashboard() async {
    setLoading(true);

    try {
      await Future.delayed(
        const Duration(milliseconds: 300),
      );

      // TODO:
      // Load user profile

      // TODO:
      // Load saved records count

      // TODO:
      // Load app version

      _userName = 'Guest';
      _savedRecords = 0;
      _appVersion = '1.0.0';

      refresh();

    } finally {
      setLoading(false);
    }
  }
}
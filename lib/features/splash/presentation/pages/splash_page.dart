import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SplashLogo(),
            ),

            SplashLoading(),

            SizedBox(height: 32),

            SplashFooter(),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

/// অ্যাপ চালুর সময় ফোনের স্টোরেজ খোলা না গেলে এই পাতা আসে।
///
/// তখন ভাষার সেটিং পড়া যায় না, তাই বাংলা ও English দুটোই লেখা।
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ExcludeSemantics(
                    child: Icon(Icons.error_outline, size: 56),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'অ্যাপ চালু করা যায়নি\nCould not start the app',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'ফোনের স্টোরেজ খোলা যায়নি। আবার চেষ্টা করুন।\n'
                    'Phone storage could not be opened. Please try again.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('আবার চেষ্টা করুন / Try again'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

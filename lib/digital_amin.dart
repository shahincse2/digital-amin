import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/screens/splash/splash_view_model.dart';
import 'router/app_router.dart';

class DigitalAmin extends StatefulWidget {
  const DigitalAmin({super.key});

  @override
  State<DigitalAmin> createState() => _DigitalAminState();
}

class _DigitalAminState extends State<DigitalAmin> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        // Add other providers here if needed
      ],
      child: MaterialApp.router(
        title: 'Digital Amin',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
            brightness: Brightness.light,
          ),
        ),
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config.dart';
import 'screens/simulator_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (AppConfig.supabaseConfigured) {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      publishableKey: AppConfig.supabaseAnonKey,
    );
  }
  runApp(const CreditosApp());
}

class CreditosApp extends StatelessWidget {
  const CreditosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Créditos Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE2001A),
          primary: const Color(0xFFE2001A),
        ).copyWith(
          surface: Colors.white,
          surfaceContainerLow: Colors.white,
          surfaceContainerHigh: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const SimulatorScreen(),
    );
  }
}

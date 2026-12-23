import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'services/akademik_service.dart';

void main() {
  runApp(const AplikasiAkademik());
}

class AplikasiAkademik extends StatelessWidget {
  const AplikasiAkademik({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B),
          primary: const Color(0xFF00796B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FAFA),
      ),
      home: DashboardScreen(service: AkademikService()),
    );
  }
}
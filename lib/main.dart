import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'services/akademik_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final service = AkademikService();
  await service.muat();

  runApp(AplikasiAkademik(service: service));
}

class AplikasiAkademik extends StatelessWidget {
  final AkademikService service;

  const AplikasiAkademik({super.key, required this.service});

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
      home: DashboardScreen(service: service),
    );
  }
}

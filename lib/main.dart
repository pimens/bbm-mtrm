import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/api_service.dart';
import 'pages/login_page.dart';
import 'pages/scan_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Paksa portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Inisialisasi locale Bahasa Indonesia untuk intl
  await initializeDateFormatting('id_ID', null);

  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  final isLoggedIn = await ApiService.isLoggedIn();
  runApp(BBMApp(isLoggedIn: isLoggedIn));
}

class BBMApp extends StatelessWidget {
  final bool isLoggedIn;
  const BBMApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BBM MTRM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A237E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: isLoggedIn ? const ScanPage() : const LoginPage(),
    );
  }
}


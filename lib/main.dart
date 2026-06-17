import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'screens/ana_sayfa.dart';
import 'screens/giris_sayfasi.dart';

void main() {
  // Windows ve Linux için SQLite başlatma
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(const TarifDefteriApp());
}

class TarifDefteriApp extends StatelessWidget {
  const TarifDefteriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarif Defterim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          primary: const Color(0xFF1E88E5),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5FAFF),
        useMaterial3: true,
        fontFamily: 'Roboto',
        // Genel kart teması
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        // AppBar teması
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E88E5),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const GirisSayfasi(),
    );
  }
}

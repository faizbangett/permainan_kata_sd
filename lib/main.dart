import 'package:flutter/material.dart';
import 'landing_page.dart';
import 'start_page.dart';
import 'instruction_page.dart';
import 'setting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Indonesian Kingdom',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Kustomisasi tema untuk button
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(200, 50),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: LandingPage(
        onStart: () {
          // Fungsi ini sekarang ditangani langsung di LandingPage
        },
        onStats: () {
          // TODO: Implementasi navigasi ke halaman statistik
          print('Stats button pressed');
        },
      ),
      routes: {
        '/start': (context) => StartPage(
              onKingdomSelected: (kingdom) {
                print('Kerajaan yang dipilih: $kingdom');
                // TODO: Implementasi navigasi ke halaman game
              },
            ),
        '/instructions': (context) => const InstructionsPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
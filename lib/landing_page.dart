import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'setting_page.dart';
import 'instruction_page.dart';
import 'start_page.dart';
import 'stats_page.dart';

class LandingPage extends StatelessWidget {
  final Function() onStart;
  final Function() onStats;

  const LandingPage({required this.onStart, required this.onStats, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: BackgroundGame()), // Background kosong dari Flame

          Positioned(
            top: 20,
            right: 20,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.help_outline, color: const Color.fromARGB(255, 0, 0, 0)),
                  onPressed: () {
                    // Tambahkan logika untuk membuka panduan
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const InstructionsPage()),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.settings, color: const Color.fromARGB(255, 0, 0, 0)),
                  onPressed: () {
                    // Tambahkan logika untuk membuka pengaturan
                     Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SettingsPage()),
                    );
                  },
                ),
              ],
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'INDONESIAN KINGDOM',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StartPage(
                          onKingdomSelected: (kingdom) {
                            print('Kerajaan yang dipilih: $kingdom');
                            // TODO: Implementasi navigasi ke halaman game
                          },
                        ),
                      ),
                    );
                  },
                  child: Text('START'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StatsPage()),
                    );
                  },
                  child: Text('STATS'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Game kosong sebagai background
class BackgroundGame extends FlameGame {
  @override
  Color backgroundColor() => Colors.white;
  
  @override
  Future<void> onLoad() async {
    // Bisa ditambahkan komponen lain jika diperlukan
  }
} 

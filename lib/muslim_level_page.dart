import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'setting_page.dart';
import 'instruction_page.dart';

class MuslimLevelPage extends StatelessWidget {
  const MuslimLevelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          GameWidget(game: BackgroundGame()),

          // Tombol Setting dan Petunjuk
          Positioned(
            top: 20,
            right: 20,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.help_outline, color: Color.fromARGB(255, 0, 0, 0)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const InstructionsPage()),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.settings, color: Color.fromARGB(255, 0, 0, 0)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SettingsPage()),
                    );
                  },
                ),
              ],
            ),
          ),

          // Konten Utama
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'MUSLIM',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const SizedBox(height: 40),
                // Level 1
                ElevatedButton(
                  onPressed: () {
                    // TODO: Navigasi ke game level 1
                    print('Level 1 Muslim dipilih');
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('Level 1'),
                ),
                const SizedBox(height: 20),
                // Level 2
                ElevatedButton(
                  onPressed: () {
                    // TODO: Navigasi ke game level 2
                    print('Level 2 Muslim dipilih');
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('Level 2'),
                ),
                const SizedBox(height: 20),
                // Level 3
                ElevatedButton(
                  onPressed: () {
                    // TODO: Navigasi ke game level 3
                    print('Level 3 Muslim dipilih');
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('Level 3'),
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
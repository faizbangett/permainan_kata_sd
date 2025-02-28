import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'setting_page.dart';
import 'instruction_page.dart';
import 'game/level1_hindubuddha.dart';
import 'game/level2_hindubuddha.dart';
import 'game/level3_hindubuddha.dart';
import 'utils/level_manager.dart';

class HinduBuddhaLevelPage extends StatefulWidget {
  const HinduBuddhaLevelPage({Key? key}) : super(key: key);

  @override
  State<HinduBuddhaLevelPage> createState() => _HinduBuddhaLevelPageState();
}

class _HinduBuddhaLevelPageState extends State<HinduBuddhaLevelPage> {
  bool isLevel1Completed = true;
  bool isLevel2Completed = true ;

  @override
  void initState() {
    super.initState();
    _loadLevelStatus();
  }

  Future<void> _loadLevelStatus() async {
    final level1Status = await LevelManager.isLevelCompleted(1);
    final level2Status = await LevelManager.isLevelCompleted(2);
    
    setState(() {
      isLevel1Completed = level1Status;
      isLevel2Completed = level2Status;
    });
  }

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
                  'HINDU & BUDDHA',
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Level1HinduBuddha(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('Level 1'),
                ),
                const SizedBox(height: 20),
                // Level 2
                ElevatedButton(
                  onPressed: isLevel1Completed
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Level2HinduBuddha(),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('Level 2'),
                ),
                const SizedBox(height: 20),
                // Level 3
                ElevatedButton(
                  onPressed: isLevel2Completed
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Level3HinduBuddha(),
                            ),
                          );
                        }
                      : null,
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
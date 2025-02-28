import 'package:flutter/material.dart';
import 'account_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  double musicVolume = 0.5;
  double gameVolume = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255), // Tema gelap
      body: SafeArea(
        child: Stack(
          children: [
            // Konten utama dengan slider dan tombol akun, berada di tengah layar
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Music Volume
                  Text(
                    'Music Volume',
                    style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 20),
                  ),
                  Slider(
                    value: musicVolume,
                    min: 0,
                    max: 1,
                    divisions: 10,
                    label: '${(musicVolume * 100).round()}',
                    onChanged: (value) {
                      setState(() {
                        musicVolume = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  // Game Volume
                  Text(
                    'Game Volume',
                    style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 20),
                  ),
                  Slider(
                    value: gameVolume,
                    min: 0,
                    max: 1,
                    divisions: 10,
                    label: '${(gameVolume * 100).round()}',
                    onChanged: (value) {
                      setState(() {
                        gameVolume = value;
                      });
                    },
                  ),
                  const SizedBox(height: 30),
                  // Tombol Akun
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AccountPage()),
                      );
                    },
                    child: const Text('Akun'),
                  ),
                ],
              ),
            ),
            // Tombol X di pojok kanan atas untuk kembali ke halaman landing
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.black, size: 30),
                onPressed: () {
                  Navigator.pop(context); // Kembali ke halaman sebelumnya (LandingPage)
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

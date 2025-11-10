import 'package:flutter/material.dart';
import 'utils/audio_manager.dart';
import 'package:permainan_kata_anak_sd/auth/auth.dart';
// import 'package:permainan_kata_anak_sd/auth/register.dart';

class SettingsPage extends StatefulWidget {
  final Function()? onStart;
  final Function()? onStats;


  SettingsPage({this.onStart, this.onStats, Key? key}) : super(key: key);

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final AuthService _auth = AuthService();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.jpg'),
            fit: BoxFit.cover, // Menutupi seluruh layar
          ),
        ),
        child: Stack(
          children: [
            // Konten utama dengan slider dan tombol akun, berada di tengah layar            
              Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [                                                      

                  Container(
                    width: 300,
                    height: 70,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/icons/button.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        AudioManager.playClickSound();
                        await _auth.signout();
                        Navigator.pop(context);
                      },
                      style: ButtonStyle(
                        minimumSize:
                            MaterialStateProperty.all(const Size(0, 0)),
                        backgroundColor:
                            MaterialStateProperty.all(Colors.transparent),
                        elevation: MaterialStateProperty.all(0),
                        shape: MaterialStateProperty.all(RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        )),
                        overlayColor:
                            MaterialStateProperty.all(Colors.transparent),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(
                          fontFamily: 'Bestime',
                          color: Color.fromARGB(255, 103, 75, 47),
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),                                                     
                ],
              ),
            ),

            // Tombol X di pojok kanan atas untuk kembali ke halaman landing
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: Image.asset(
                  'assets/icons/exit.png',
                  width: 40,
                  height: 40,
                ),
                onPressed: () {
                  AudioManager.playClickSound();
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

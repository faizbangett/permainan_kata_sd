import 'package:flutter/material.dart';
import 'package:permainan_kata_anak_sd/auth/auth.dart';
import 'package:permainan_kata_anak_sd/auth/verification.dart';
import 'package:permainan_kata_anak_sd/landing_page.dart';
import 'package:permainan_kata_anak_sd/auth/login.dart';
import '../utils/audio_manager.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _auth = AuthService();
  final _name = TextEditingController();
  final _password = TextEditingController();
  final _email = TextEditingController();

  bool isValidEmail(String email) {
    return RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
        .hasMatch(email);
  }

  @override
  void dispose() {
    super.dispose();
    _name.dispose();
    _password.dispose();
    _email.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }

  goToLandingPage(BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LandingPage(
                  onStart: () {},
                  onStats: () {},
                )),
      );

  goToLogin(BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(), // <--- tambahkan const
        ),
      );

  Future<void> _register() async {
    final name = _name.text.trim();
    final email = _email.text.trim();
    final password = _password.text;

    // Validasi 1: Cek semua field terisi
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _showMessage('Semua data harus lengkap.');
      return;
    }

    // Validasi 2: Email harus @gmail.com
    if (!isValidEmail(email)) {
      _showMessage('Email tidak valid.');
      return;
    }

    // Validasi 3: Password minimal 6 karakter
    if (password.length < 6) {
      _showMessage('Password harus terdiri dari minimal 6 karakter.');
      return;
    }

    // Jika semua validasi lolos, lanjut register
    final user = await _auth.createUserWithEmailAndPassword(email, password);

    if (user != null) {
      // Optional: simpan username di Firestore/Realtime DB kalau perlu
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => VerificationPage(user: user)),
      );
    } else {
      _showMessage('Gagal mendaftar. Coba lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_loginregister.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 20,
              right: 20,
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
            Container(
              padding: const EdgeInsets.all(40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage(
                                'assets/icons/textfield.png'), // ganti path jika beda
                            fit: BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: TextField(
                          controller: _name,
                          decoration: InputDecoration(
                            hintText: _name.text.isEmpty ? 'Username' : null,
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(
                            fontFamily:
                                'Bestime', // Gunakan nama family yang sama dengan pubspec.yaml
                            fontSize: 18,
                            color: Color.fromARGB(255, 38, 80,
                                4), // Pastikan teks terlihat di atas background
                          ),
                          onChanged: (_) {
                            setState(() {}); // Update UI ketika teks berubah
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage(
                                'assets/icons/textfield.png'), // ganti path jika beda
                            fit: BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: TextField(
                          controller: _password,
                          decoration: InputDecoration(
                            hintText:
                                _password.text.isEmpty ? 'Password' : null,
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(
                            fontFamily:
                                'Bestime', // Gunakan nama family yang sama dengan pubspec.yaml
                            fontSize: 18,
                            color: Color.fromARGB(255, 84, 60,
                                36), // Pastikan teks terlihat di atas background
                          ),
                          onChanged: (_) {
                            setState(() {}); // Update UI ketika teks berubah
                          },
                          obscureText: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage(
                                'assets/icons/textfield.png'), // ganti path jika beda
                            fit: BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: TextField(
                          controller: _email,
                          decoration: InputDecoration(
                            hintText: _email.text.isEmpty ? 'Email' : null,
                            border: InputBorder.none,
                          ),
                          style: const TextStyle(
                            fontFamily:
                                'Bestime', // Gunakan nama family yang sama dengan pubspec.yaml
                            fontSize: 18,
                            color: Color.fromARGB(255, 84, 60,
                                36), // Pastikan teks terlihat di atas background
                          ),
                          onChanged: (_) {
                            setState(() {}); // Update UI ketika teks berubah
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () async {
                      await _register();
                      AudioManager.playClickSound();
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(150, 55),
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ).copyWith(
                      // Gunakan MaterialStateProperty untuk overlay transparan
                      overlayColor:
                          MaterialStateProperty.all(Colors.transparent),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.transparent),
                    ),
                    child: Ink(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/icons/button.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        width: 150,
                        height: 55,
                        child: const Text(
                          'Register',
                          style: TextStyle(
                            fontFamily: 'Bestime',
                            color: Color.fromARGB(255, 103, 75, 47),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      goToLogin(context);
                      AudioManager.playClickSound();
                    },
                    child: Stack(
                      children: [
                        // Outline (stroke)
                        Text(
                          'Sudah punya akun? Login di sini',
                          style: TextStyle(
                            fontFamily: 'Bestime',
                            fontSize: 15,
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 2
                              ..color = Color.fromARGB(
                                  255, 65, 44, 23), // warna border
                          ),
                        ),
                        // Fill (inner text)
                        const Text(
                          'Sudah punya akun? Login di sini',
                          style: TextStyle(
                            fontFamily: 'Bestime',
                            fontSize: 15,
                            color: Color.fromARGB(255, 182, 134, 86),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:permainan_kata_anak_sd/auth/auth.dart';
import 'package:permainan_kata_anak_sd/landing_page.dart';
import 'package:permainan_kata_anak_sd/auth/register.dart';
import 'package:permainan_kata_anak_sd/auth/forgot_password.dart';
import '../utils/audio_manager.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _auth = AuthService();

  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _email.dispose();
    _password.dispose();
  }

  goToLandingPage(BuildContext context) => Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LandingPage(
                  onStart: () {},
                  onStats: () {},
                )),
      );

  Future<void> _login() async {
    // Cek jika field kosong
    if (_email.text.isEmpty || _password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Silakan isi email dan password."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      AudioManager.playClickSound(); // Menambahkan efek suara
      final user = await _auth.loginUserWithEmailAndPassword(
        _email.text.trim(),
        _password.text.trim(),
      );

      if (user != null) {
        if (user.emailVerified) {
          goToLandingPage(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Silakan verifikasi email terlebih dahulu."),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      if (e.code == 'user-not-found') {
        errorMessage = "Email tidak ditemukan.";
      } else if (e.code == 'invalid-credential' || e.code == 'wrong-password') {
        errorMessage = "Password salah. Silakan coba lagi.";
      } else {
        errorMessage = "Terjadi kesalahan: ${e.message}";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Terjadi kesalahan: ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_loginregister.png'),
            fit: BoxFit.cover, // Menutupi seluruh layar
          ),
        ),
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
                    controller: _email,
                    decoration: InputDecoration(
                      hintText: _email.text.isEmpty ? 'Email' : null,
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
                      hintText: _password.text.isEmpty ? 'Password' : null,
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
            const SizedBox(height: 5),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ForgotPassword()));
                },
                child: Stack(
                  children: [
                    // Outline (stroke)
                    Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontFamily: 'Bestime',
                        fontSize: 13,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1.8
                          ..color = const Color.fromARGB(255, 65, 44, 23),
                      ),
                    ),
                    // Fill (inner text)
                    const Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontFamily: 'Bestime',
                        fontSize: 13,
                        color: Color.fromARGB(255, 182, 134, 86),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ).copyWith(
                      overlayColor:
                          MaterialStateProperty.all(Colors.transparent),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.transparent),
                    ),
                    child: Ink(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/icons/button.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontFamily: 'Bestime',
                            color: Color.fromARGB(255, 103, 75, 47),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15), // Spasi antar tombol
                SizedBox(
                  width: 100,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () async {
                      await _auth.LoginWithGoogle();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ).copyWith(
                      overlayColor:
                          MaterialStateProperty.all(Colors.transparent),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.transparent),
                    ),
                    child: Ink(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/icons/button.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Google',
                          style: TextStyle(
                            fontFamily: 'Bestime',
                            color: Color.fromARGB(255, 103, 75, 47),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () async {
                _goToRegister();
                AudioManager.playClickSound();
              },
              child: Stack(
                children: [
                  // Outline (stroke)
                  Text(
                    'Belum punya akun? Daftar di sini',
                    style: TextStyle(
                      fontFamily: 'Bestime',
                      fontSize: 15,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 2
                        ..color =
                            Color.fromARGB(255, 65, 44, 23), // warna border
                    ),
                  ),
                  // Fill (inner text)
                  const Text(
                    'Belum punya akun? Daftar di sini',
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
    );
  }

  _goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterPage()),
    ).then((_) {
      setState(() {}); // Refresh setelah register
    });
  }
}

// Mock backend login

import 'package:flutter/material.dart';

class InstructionsPage extends StatelessWidget {
  const InstructionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Tema gelap
      body: SafeArea(
        child: Stack(
          children: [
            // Konten petunjuk di tengah halaman
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Selamat datang di Indonesian Kingdom!\n\n'
                  'Dalam game ini, kamu akan menjelajahi kerajaan yang misterius, memecahkan teka-teki, '
                  'dan menghadapi berbagai tantangan untuk meraih kemenangan. Gunakan kontrol yang tersedia '
                  'untuk bergerak, menghindari rintangan, dan mengumpulkan item berharga.\n\n'
                  'Pastikan kamu memahami setiap petunjuk yang muncul dan gunakan strategi terbaik untuk '
                  'menaklukkan setiap level. Semoga petualanganmu menyenangkan dan penuh tantangan!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 1, 1, 1),
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            // Tombol back di pojok kanan atas untuk kembali ke halaman sebelumnya
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 0, 0, 0), size: 30),
                onPressed: () {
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

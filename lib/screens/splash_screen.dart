import 'dart:async';
import 'package:flutter/material.dart';
import 'home_screen.dart'; // Pastikan file ini ada

// Definisi Warna Khas Bank BJB
const Color _bjbDeepBlue = Color(0xFF003892); // Biru Korporat Tua (Solid)
const Color _bjbAccentYellow = Color(0xFFFFC700); // Kuning Aksen

// Widget terpisah untuk Logo Aplikasi
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/login.png', // Ganti dengan path aset yang benar
      width: 110, // Atur ukuran agar konsisten
      height: 110,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  // Menggunakan Animation<double> untuk transisi Fade dan Scale
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Durasi animasi
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000), // Durasi 1 detik
    );

    // Kurva untuk efek Scale-up/Fade-in yang premium (dengan sedikit 'pantulan' elegan)
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    // Durasi total splash screen sebelum navigasi
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan warna Biru Tua BJB solid (khas BJB Digi)
      body: Container(
        color: _bjbDeepBlue, // Background solid
        child: Center(
          // Menggabungkan ScaleTransition dan FadeTransition
          child: ScaleTransition(
            scale: _animation,
            child: FadeTransition(
              opacity: _animation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Menggunakan widget AppLogo yang siap menerima aset
                  const AppLogo(),
                  const SizedBox(height: 20),
                  const Text(
                    'FINANCE MATE', // Ganti ini dengan "BJB DIGI" jika itu nama aplikasinya
                    style: TextStyle(
                      color: Colors
                          .white, // Teks Putih agar kontras di latar belakang biru solid
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      // Menghapus shadow yang berat untuk tampilan modern BJB Digi
                    ),
                  ),
                  const SizedBox(height: 80), // Jarak lebih jauh ke loader
                  // Indikator loading dengan warna Kuning Emas
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(_bjbAccentYellow),
                    strokeWidth: 3.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

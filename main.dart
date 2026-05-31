import 'package:flutter/material.dart';
import 'layar_pilih_hewan.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aktivitas2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6AA76A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEFF7EF), // soft background
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6AA76A),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/pilih': (context) => const LayarPilihHewan(),
      },
    );
  }

  static void showInfoDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Aktivitas1',
      applicationVersion: '1.0',
      applicationLegalese: 'UNTAG Surabaya - Praktikum PAB',
      children: const [
        Text('Aplikasi sederhana untuk memilih hewan dan melihat informasinya.'),
      ],
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const boldText = TextStyle(color: Colors.black87, fontWeight: FontWeight.bold);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final h = constraints.maxHeight;
            final w = constraints.maxWidth;

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.05),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: h * 0.03),
                  const Text('UNTAG SURABAYA', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 6),
                  const Text('PRAKTIKUM PAB 2026', style: TextStyle(fontSize: 16, color: Colors.black54)),
                  SizedBox(height: h * 0.04),

                  Text('1462300098', style: boldText.copyWith(fontSize: 16)),
                  SizedBox(height: h * 0.03),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: w * 0.78,
                      height: h * 0.48,
                      child: Image.asset(
                        'assets/foto_profil.jpg',
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.03),

                  Text('Gilang Labuh Samudra', style: boldText.copyWith(fontSize: 20)),
                  SizedBox(height: h * 0.04),

                  SizedBox(
                    width: w * 0.92,
                    height: 60,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.login, size: 24),
                      label: const Text(
                        'Masuk',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'serif',
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const LayarPilihHewan(),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: h * 0.03),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        backgroundColor: const Color(0xFFEFF7EF),
        selectedItemColor: const Color(0xFF4D8A4D),
        unselectedItemColor: const Color(0xFF7F7F7F),
        selectedIconTheme: const IconThemeData(size: 28),
        unselectedIconTheme: const IconThemeData(size: 24),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
        iconSize: 26,
        onTap: (index) {
          if (index == 1) {
            Navigator.of(context).pushReplacementNamed('/pilih');
          } else if (index == 2) {
            MyApp.showInfoDialog(context);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: 'Hewan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}

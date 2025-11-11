import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'halaman_login_screen.dart';

class HalamanProfilScreen extends StatefulWidget {
  const HalamanProfilScreen({super.key});

  @override
  State<HalamanProfilScreen> createState() => _HalamanProfilScreenState();
}

class _HalamanProfilScreenState extends State<HalamanProfilScreen> {
  int loveCount = 120;
  int thumbnailCount = 45;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF11224E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF11224E),
        elevation: 0,
        title: const Text('Profil', style: TextStyle(color: Color(0xFFEEEEEE))),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Foto profil
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF87B1B), width: 2),
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.asset('assets/profil.jpeg', fit: BoxFit.cover),
              ),
              const SizedBox(height: 24),

              // Icon love dan thumbnail
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Favorite
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        loveCount += 1;
                      });
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.favorite, color: Color(0xFFF87B1B)),
                        const SizedBox(width: 8),
                        Text(
                          loveCount.toString(),
                          style: const TextStyle(
                            color: Color(0xFFEEEEEE),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Thumb up
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        thumbnailCount += 1;
                      });
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.thumb_up, color: Color(0xFFF87B1B)),
                        const SizedBox(width: 8),
                        Text(
                          thumbnailCount.toString(),
                          style: const TextStyle(
                            color: Color(0xFFEEEEEE),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // About Me
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'About Me',
                  style: TextStyle(
                    color: Color(0xFFF87B1B),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque a tempor odio.'
                ' In finibus malesuada porta. Mauris fringilla ligula a nisi tempus sollicitudin.',
                style: TextStyle(color: Color(0xFFEEEEEE), fontSize: 14),
              ),
              const SizedBox(height: 40),

              // Tombol logout
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Logout pakai GetX
                    Get.offAll(() => const HalamanLoginScreen());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF87B1B),
                    foregroundColor: const Color(0xFFEEEEEE),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

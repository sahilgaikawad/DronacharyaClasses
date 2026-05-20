import 'package:flutter/material.dart';

// ⚠️ Yahan humne tumhari Onboarding file ko import kiya hai
import 'onboarding_screen.dart';

class DronacharyaSplashScreen extends StatelessWidget {
  // === TERE EXACT IMAGE PATHS ===
  final String logoAssetPath =
      'assets/images/WhatsApp Image 2026-03-12 at 08.57.04.jpeg';

  final String nameArtAssetPath =
      'assets/images/Picsart_26-03-12_09-10-10-757.png';

  final String contactBarAssetPath =
      'assets/images/Picsart_26-03-12_09-16-03-142.png';

  const DronacharyaSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 📱 Screen ka size nikalne ke liye
    final size = MediaQuery.of(context).size;

    // Colors
    const Color gradientTopColor = Color(0xFFFFE082);
    const Color gradientBottomColor = Color(0xFFFFB300);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [gradientTopColor, gradientBottomColor],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Top Space
                const Spacer(flex: 3),

                // === 1. RESPONSIVE LOGO AREA (Bada kar diya - 65%) ===
                Container(
                  width: size.width * 0.65,
                  height: size.width * 0.65,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        20,
                      ), // Padding thodi kam ki taki logo aur bada dikhe
                      child: Image.asset(logoAssetPath, fit: BoxFit.contain),
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // === 2. IMAGES ONLY BLOCK (Text hata diya, images badi kar di) ===
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dronacharya Name Art Image
                    Image.asset(
                      nameArtAssetPath,
                      fit: BoxFit.contain,
                      height: 110, // 80 se 110 kar diya
                    ),

                    const SizedBox(height: 15),

                    // Contact Bar Image
                    Image.asset(
                      contactBarAssetPath,
                      fit: BoxFit.contain,
                      width: size.width * 0.95, // 85% se 95% kar diya
                    ),
                  ],
                ),

                const Spacer(flex: 2),

                // === 3. GET STARTED BUTTON ===
                ElevatedButton(
                  onPressed: () {
                    // YAHAN BUTTON KO ONBOARDING SCREEN SE LINK KIYA HAI
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDE68A),
                    foregroundColor: Colors.black,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: const Size(double.infinity, 55),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "GET STARTED",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.arrow_circle_right_outlined, size: 28),
                    ],
                  ),
                ),

                // Button ko upar push karne ke liye niche bada gap de diya
                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

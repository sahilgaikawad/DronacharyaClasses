import 'package:flutter/material.dart';

// ⚠️ Yahan RoleSelectionScreen ko import kiya hai
import 'role_selection_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 📱 Screen size
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Niche se upar aane wala Yellow Gradient (Top me white)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.5, 1.0], // Aadha screen white, niche ka yellow
            colors: [Colors.white, Color(0xFFFFE082)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // === 1. ILLUSTRATION IMAGE ===
                Image.asset(
                  'assets/images/WhatsApp Image 2026-04-01 at 16.53.55.jpeg',
                  height: size.height * 0.35,
                  fit: BoxFit.contain,
                ),

                const Spacer(flex: 1),

                // === 2. TITLE ===
                const Text(
                  "Welcome to Dronacharya",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFFB300), // Tumhara dark yellow color
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 15),

                // === 3. SUBTITLE ===
                const Text(
                  "Your go-to platform for live sessions and on-demand courses. We're excited to help you learn and grow!",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.black54, // Greyish text
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                // === 4. PAGE INDICATORS (Wo chhote dots) ===
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Active Pill (Bada wala)
                    Container(
                      width: 20,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Inactive Circle (Khali gola)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFFFB300),
                          width: 1.5,
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 2),

                // === 5. BUTTONS (Skip & Continue) ===
                Row(
                  children: [
                    // SKIP BUTTON
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // SKIP dabane par bhi Role Selection pe jayega
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RoleSelectionScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFB300),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: const BorderSide(
                            color: Colors.white,
                            width: 2,
                          ), // White border
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: const Text(
                          "Skip",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15), // Dono buttons ke beech ka gap
                    // CONTINUE BUTTON
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // CONTINUE dabane par Role Selection pe jayega
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RoleSelectionScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFB300),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: const BorderSide(
                            color: Colors.white,
                            width: 2,
                          ), // White border
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40), // Bottom safe space
              ],
            ),
          ),
        ),
      ),
    );
  }
}

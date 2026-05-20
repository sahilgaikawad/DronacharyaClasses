import 'package:flutter/material.dart';

// ⚠️ YAHAN NAYA IMPORT DAALA HAI (Taki isko LoginScreen mil jaye)
import 'login_screen.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  // Konsa role select kiya hai, wo yahan store hoga
  String selectedRole = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Ekdum clean white background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Back button takki user wapas onboarding pe ja sake
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // === HEADINGS ===
              const Text(
                "Welcome to Dronacharya classes!",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              const Text(
                "How would you like to join us?",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              const Text(
                "Select an option from below",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 40),

              // === 4 ROLE BUTTONS ===
              _buildRoleCard("As a Class Owner", "👔"),
              const SizedBox(height: 15),
              _buildRoleCard("As a Teacher", "👩‍🏫"),
              const SizedBox(height: 15),
              _buildRoleCard("As a Student", "👨‍🎓"),
              const SizedBox(height: 15),
              _buildRoleCard("As a Parent", "👨‍👩‍👦"),

              const Spacer(),

              // === CONTINUE BUTTON ===
              ElevatedButton(
                // Agar koi role select nahi kiya, toh button disable rahega (null)
                onPressed: selectedRole.isEmpty
                    ? null
                    : () {
                        // ⚠️ YAHAN CHANGE KIYA HAI: Direct naye LoginScreen pe bhej rahe hain
                        // Aur jo role select hua hai wo aage bhej rahe hain
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                LoginScreen(selectedRole: selectedRole),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300), // Yellow
                  disabledBackgroundColor:
                      Colors.grey.shade300, // Disabled color
                  elevation: selectedRole.isEmpty ? 0 : 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 55),
                ),
                child: const Text(
                  "CONTINUE",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // === DESIGN FOR ROLE CARD (Yellow when selected, White when not) ===
  Widget _buildRoleCard(String title, String emoji) {
    bool isSelected = selectedRole == title;

    return GestureDetector(
      onTap: () {
        // Jab user click karega, screen update hogi
        setState(() {
          selectedRole = title;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFB300) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? const Color(0xFFFFB300) : Colors.grey.shade300,
            width: 1.5,
          ),
          // Halke shadow effect ke liye
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                // Select hone par text bold aur white ho jayega
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

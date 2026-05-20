import 'package:flutter/material.dart';

// ⚠️ YAHAN OTP SCREEN KA IMPORT DAALA HAI
import 'otp_verification_screen.dart';

class LoginScreen extends StatefulWidget {
  // Pichle page se select kiya hua role yahan aayega
  final String selectedRole;

  const LoginScreen({super.key, required this.selectedRole});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Custom Back Button jisme "Back" text bhi ho
        leadingWidth: 90,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          label: const Text(
            "Back",
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Left align
            children: [
              const SizedBox(height: 20),

              // === 1. TITLE ===
              const Text(
                "Login with OTP",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 10),

              // === 2. SELECTED ROLE INDICATOR ===
              // Yeh user ko dikhayega ki usne kya select kiya hai
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1), // Light yellow bg
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.verified_user,
                      size: 16,
                      color: Color(0xFFFFB300),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Logging in ${widget.selectedRole}", // e.g., Logging in As a Teacher
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF59E0B),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 35),

              // === 3. MOBILE NUMBER INPUT FIELD ===
              const Text(
                "Mobile Number",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 8),

              // Custom Input Box (Design jaisa banane ke liye)
              Container(
                height: 55,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    // Country Code Area
                    const Padding(
                      padding: EdgeInsets.only(left: 15, right: 5),
                      child: Text(
                        "🇮🇳 +91", // Indian Flag & Code
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey),

                    const SizedBox(width: 5),

                    // Vertical Divider Line
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.grey.shade300,
                    ),

                    // Input TextField
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType:
                            TextInputType.phone, // Number wala keyboard khulega
                        style: const TextStyle(
                          fontSize: 16,
                          letterSpacing: 1.5,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "1234567890",
                          hintStyle: TextStyle(
                            color: Colors.black26,
                            letterSpacing: 1.0,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 15),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // === 4. CONTINUE BUTTON (YELLOW) ===
              ElevatedButton(
                onPressed: () {
                  // ⚠️ YAHAN CHANGE KIYA HAI: Direct naye OTP Screen pe bhej rahe hain
                  // Aur phone number aur selectedRole aage bhej rahe hain
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OtpVerificationScreen(
                        // "+91 " lagakar phone number bhej rahe hain
                        phoneNumber: "+91 ${_phoneController.text}",
                        selectedRole: widget.selectedRole,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // Thode kam gol corners, design jaisa
                  ),
                  minimumSize: const Size(double.infinity, 55),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

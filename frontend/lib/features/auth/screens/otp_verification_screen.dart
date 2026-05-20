import 'package:flutter/material.dart';
import 'dart:async'; // Timer ke liye

// ⚠️ Yahan Nayi file ka import add kiya hai
import 'name_entry_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final String selectedRole;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.selectedRole,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  // OTP 6 digit ka hai, toh 6 controllers aur focus nodes chahiye
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  // Timer variables
  Timer? _timer;
  int _start = 39; // Design ke hisaab se start value

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void startTimer() {
    setState(() {
      _start = 39;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          timer.cancel();
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // === 1. TITLE ===
              const Text(
                "Enter verification code",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 10),

              // === 2. SUBTITLE WITH DYNAMIC PHONE NUMBER ===
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                  children: [
                    const TextSpan(
                      text: "Enter the verification code sent to ",
                    ),
                    TextSpan(
                      text: widget.phoneNumber.isEmpty
                          ? "(---) --- ----"
                          : widget.phoneNumber,
                      style: const TextStyle(
                        color: Color(0xFFFFB300), // Yellow color for number
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // === 3. OTP INPUT BOXES ===
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) => _buildOtpBox(index)),
              ),
              const SizedBox(height: 30),

              // === 4. CONTINUE BUTTON ===
              ElevatedButton(
                onPressed: () {
                  // Saare boxes ka text milakar final OTP banayenge
                  String otp = _controllers.map((e) => e.text).join();
                  debugPrint(
                    "Entered OTP is: $otp for Role: ${widget.selectedRole}",
                  );

                  // ⚠️ YAHAN NAYA CODE DAALA HAI (Navigate to NameEntryScreen)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NameEntryScreen(
                        phoneNumber: widget.phoneNumber,
                        selectedRole: widget.selectedRole,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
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
              const SizedBox(height: 20),

              // === 5. RESEND TIMER ===
              Center(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    children: [
                      const TextSpan(text: "Didn't receive the code? "),
                      // Agar timer 0 ho gaya toh Resend pe click kar sakte hain
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: _start == 0
                              ? () {
                                  // Resend OTP logic yahan aayega
                                  startTimer();
                                }
                              : null,
                          child: Text(
                            "Resend",
                            style: TextStyle(
                              color: _start == 0
                                  ? const Color(0xFFFFB300)
                                  : Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      TextSpan(text: _start > 0 ? " in $_start second" : ""),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === DESIGN FOR INDIVIDUAL OTP BOX ===
  Widget _buildOtpBox(int index) {
    return Container(
      width: 45,
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          // Agar us box mein focus hai, toh border yellow hogi
          color: _focusNodes[index].hasFocus
              ? const Color(0xFFFFB300)
              : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          maxLength: 1, // Sirf 1 number aayega
          decoration: const InputDecoration(
            border: InputBorder.none,
            counterText:
                "", // maxLength ke niche jo 0/1 likha aata hai use hide karne ke liye
          ),
          onChanged: (value) {
            // Agar number type kiya, toh agle dabbe pe jao
            if (value.isNotEmpty) {
              if (index < 5) {
                FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
              } else {
                // Last dabbe pe keyboard hata do
                FocusScope.of(context).unfocus();
              }
            }
            // Agar delete kiya, toh pichle dabbe pe aao
            else {
              if (index > 0) {
                FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
              }
            }
            // Border color update karne ke liye screen refresh
            setState(() {});
          },
          // Jab click ho tab bhi border update ho
          onTap: () {
            setState(() {});
          },
        ),
      ),
    );
  }
}

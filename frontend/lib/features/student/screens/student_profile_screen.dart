import 'package:flutter/material.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey.shade100, // Background color thoda light grey
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // === 1. YELLOW BACKGROUND AT TOP ===
            Container(
              height: 260,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFD54F), Color(0xFFFFB300)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // === 2. MAIN CONTENT ===
            SafeArea(
              child: Column(
                children: [
                  // App Bar (Back Button + Title)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Text(
                          "Profile",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),

                        // === 3. PROFILE CARD (Overlapping Yellow Background) ===
                        _buildProfileCard(),
                        const SizedBox(height: 20),

                        // === 4. ACADEMIC INFO CARD (Classes ID & Standard) ===
                        _buildAcademicInfoCard(),
                        const SizedBox(height: 20),

                        // === 5. EXPANDABLE MENU LIST ===
                        _buildExpandableMenus(),
                        const SizedBox(height: 20),

                        // === 6. LOGOUT BUTTON ===
                        _buildLogoutButton(context),
                        const SizedBox(height: 40),
                      ],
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

  // ==========================================
  // WIDGET BUILDERS
  // ==========================================

  // --- Profile Card ---
  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=11',
                ), // Dummy image
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.grey.shade700,
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Change Photo",
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "Muhammad Shahin", // User ka naam aayega
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            "+91 1777395216",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFFFB300), size: 18),
              const Icon(Icons.star, color: Color(0xFFFFB300), size: 18),
              const Icon(Icons.star, color: Color(0xFFFFB300), size: 18),
              const Icon(Icons.star, color: Color(0xFFFFB300), size: 18),
              const Icon(Icons.star_half, color: Color(0xFFFFB300), size: 18),
              const SizedBox(width: 8),
              const Text(
                "4.5",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Academic Info Card ---
  Widget _buildAcademicInfoCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Classes ID Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Classes ID",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                "189204 8923",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const Divider(height: 25, thickness: 1),
          // Standard Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Standard",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                "10th Grade",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Expandable Menus (Dropdown style) ---
  Widget _buildExpandableMenus() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        // Theme yahan isliye diya hai taaki ExpansionTile ke upar-neeche jo default lines aati hain wo hide ho jayein
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: Column(
          children: [
            // 1. Personal Information Dropdown
            ExpansionTile(
              leading: const Icon(Icons.person_outline, color: Colors.black87),
              title: const Text(
                "Personal Information",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  width: double.infinity,
                  color: Colors.grey.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Email: shahin@example.com",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "DOB: 15th Aug 2008",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Address: Andheri West, Mumbai",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(height: 1, color: Colors.grey.shade200),

            // 2. Support Dropdown
            ExpansionTile(
              leading: const Icon(
                Icons.headset_mic_outlined,
                color: Colors.black87,
              ),
              title: const Text(
                "Support",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  width: double.infinity,
                  color: Colors.grey.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Phone: +91 9876543210",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Email: support@dronacharya.com",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(height: 1, color: Colors.grey.shade200),

            // 3. Terms & Conditions Dropdown
            ExpansionTile(
              leading: const Icon(
                Icons.description_outlined,
                color: Colors.black87,
              ),
              title: const Text(
                "Terms & Conditions",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  width: double.infinity,
                  color: Colors.grey.shade50,
                  child: const Text(
                    "These are the dummy terms and conditions. By using this app, you agree to study hard and complete all your assignments on time. Violators will be given extra homework.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- Logout Button ---
  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: const Icon(Icons.logout, color: Colors.red),
        title: const Text(
          "Logout",
          style: TextStyle(
            color: Colors.red,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          // Logout Logic yahan aayega
          debugPrint("Logout Clicked");
        },
      ),
    );
  }
}

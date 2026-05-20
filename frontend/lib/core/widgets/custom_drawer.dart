import 'package:flutter/material.dart';

// ⚠️ YAHAN SCREENS IMPORT KI HAI (Apna path check kar lena)
import '../../features/student/screens/student_profile_screen.dart';
import '../../core/screens/notifications_screen.dart'; // ⚠️ Notification screen import kiya hai

class CustomDrawer extends StatelessWidget {
  final String userName;
  final String userRole;

  const CustomDrawer({
    super.key,
    required this.userName,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // === TOP WHITE SECTION ===
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.only(top: 60, left: 20, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/150?img=11',
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  userName, // Dynamic Name
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  userRole, // Dynamic Role (e.g., "Student")
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                    const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                    const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                    const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                    const Icon(
                      Icons.star_half,
                      color: Color(0xFFFFB300),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "4.5",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // === BOTTOM YELLOW SECTION ===
          Expanded(
            child: Container(
              color: const Color(0xFFFFB300),
              child: ListView(
                padding: const EdgeInsets.only(top: 10),
                children: [
                  _drawerItem(Icons.home_outlined, "Home", context),

                  // ⚠️ UPDATED MENU ITEMS
                  _drawerItem(
                    Icons.notifications_none,
                    "Notifications",
                    context,
                  ),
                  _drawerItem(Icons.payment_outlined, "Fees", context),
                  _drawerItem(Icons.person_outline, "Profile", context),

                  const SizedBox(height: 30),
                  _drawerItem(Icons.logout, "Log Out", context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Poppins',
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        debugPrint("$title clicked by $userRole");

        // ⚠️ NAVIGATION LOGIC
        if (title == "Profile" && userRole == "Student") {
          Navigator.pop(context); // Pehle drawer ko close karo
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudentProfileScreen(),
            ),
          );
        } else if (title == "Notifications") {
          // ⚠️ NOTIFICATIONS KA LINK ADD KIYA
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NotificationsScreen(),
            ),
          );
        } else if (title == "Home") {
          Navigator.pop(context); // Home dabane pe bas drawer band kardo
        } else {
          // Baaki buttons ke liye (jaise Fees) abhi sirf drawer band hoga
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("$title screen abhi ban rahi hai...")),
          );
        }
      },
    );
  }
}

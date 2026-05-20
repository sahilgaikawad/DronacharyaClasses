import 'package:flutter/material.dart';

// ⚠️ YAHAN NOTIFICATIONS SCREEN IMPORT KIYA HAI (Apna sahi path check kar lena agar error aaye toh)
import '../screens/notifications_screen.dart';

class CustomAppBar extends StatelessWidget {
  final VoidCallback onMenuPressed; // Drawer kholne ke liye function

  const CustomAppBar({super.key, required this.onMenuPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Menu Button
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black, size: 28),
            onPressed: onMenuPressed, // Yahan wo function call hoga
          ),

          // Logo
          Image.asset(
            'assets/images/Picsart_26-03-12_09-10-10-757.png',
            height: 45,
            fit: BoxFit.contain,
          ),

          // Notifications Button
          GestureDetector(
            onTap: () {
              // Click karne par Notification page khulega
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.notifications_none, size: 22),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFB300),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      "5",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

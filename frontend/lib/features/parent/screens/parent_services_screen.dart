import 'package:flutter/material.dart';

// ⚠️ TUMHARE EXISTING SCREENS KA IMPORT (Path sahi kar lena)
import 'package:frontend/features/student/screens/attendance_screen.dart';
import 'package:frontend/features/student/screens/fees_screen.dart';
import 'package:frontend/features/student/screens/exam_score_screen.dart';
import 'package:frontend/features/student/screens/timetable_screen.dart';
import 'package:frontend/features/parent/screens/leave_manager_screen.dart';
import 'package:frontend/features/parent/screens/teacher_contact_screen.dart';
import 'package:frontend/features/parent/screens/gallery_screen.dart';

// ⚠️ STUDENT WALI NOTIFICATION SCREEN YAHAN IMPORT KI HAI
import 'package:frontend/core/screens/notifications_screen.dart';

class ParentServicesScreen extends StatelessWidget {
  const ParentServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Services ki list jo grid me dikhegi
    final List<Map<String, dynamic>> services = [
      {
        "title": "Attendance",
        "desc": "Check daily presence",
        "icon": Icons.fact_check_outlined,
        "color": const Color(0xFF81C784),
        "page": const AttendanceScreen(),
      },
      {
        "title": "Fees & Dues",
        "desc": "Payment & receipts",
        "icon": Icons.account_balance_wallet_outlined,
        "color": const Color(0xFFF06292),
        "page": const FeesScreen(),
      },
      {
        "title": "Exam Results",
        "desc": "Marks & performance",
        "icon": Icons.bar_chart_rounded,
        "color": const Color(0xFF64B5F6),
        "page": const ExamScoreScreen(),
      },
      {
        "title": "Class Schedule",
        "desc": "Daily timetable",
        "icon": Icons.calendar_today_outlined,
        "color": const Color(0xFFBA68C8),
        "page": const TimetableScreen(),
      },
      {
        "title": "Leave Manager",
        "desc": "Apply for absence",
        "icon": Icons.event_busy_outlined,
        "color": const Color(0xFF4DB0E1),
        "page": const LeaveManagerScreen(),
      },
      {
        "title": "Notice Board",
        "desc": "Latest announcements",
        "icon": Icons.campaign_outlined,
        "color": const Color(0xFFFFB74D),
        // ⚠️ YAHAN NOTIFICATIONS SCREEN LINK KAR DIYA HAI
        "page": const NotificationsScreen(),
      },
      {
        "title": "Teacher Contact",
        "desc": "Call teachers directly",
        "icon": Icons.connect_without_contact_outlined,
        "color": const Color(0xFF9575CD),
        "page": const TeacherContactScreen(),
      },
      {
        "title": "Gallery",
        "desc": "Classroom photos",
        "icon": Icons.photo_library_outlined,
        "color": const Color(0xFFAED581),
        "page": const GalleryScreen(), // Placeholder
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "All Services",
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black87,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Ek row me 2 cards
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.1, // Card ki height adjust karne ke liye
          ),
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return _buildServiceCard(context, service);
          },
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, Map<String, dynamic> service) {
    return GestureDetector(
      onTap: () {
        if (service['page'] != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => service['page']),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("${service['title']} feature coming soon!")),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: (service['color'] as Color).withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (service['color'] as Color).withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(service['icon'], color: service['color'], size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              service['title'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              service['desc'],
              style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

// ⚠️ CUSTOM WIDGETS IMPORTS
import 'package:frontend/core/widgets/custom_app_bar.dart';
import 'package:frontend/core/widgets/custom_drawer.dart';

// ⚠️ SCREENS IMPORTS (Path verify kar lena)
import 'package:frontend/core/widgets/all_teachers_screen.dart';
import 'package:frontend/core/screens/all_toppers_screen.dart';
import 'package:frontend/features/student/screens/exam_score_screen.dart';
import 'package:frontend/features/student/screens/assignment_screen.dart';
import 'package:frontend/features/student/screens/timetable_screen.dart';
// ⚠️ NAYA IMPORT: Curriculum Screen
import 'package:frontend/features/student/screens/curriculum_screen.dart';
import 'package:frontend/features/student/screens/attendance_screen.dart';
import 'package:frontend/features/student/screens/fees_screen.dart';
import 'package:frontend/features/student/screens/digital_library_screen.dart';
import 'package:frontend/features/student/screens/ask_doubt_screen.dart';
import 'package:frontend/features/student/screens/feedback_list_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ⚠️ CUSTOM DRAWER
      drawer: const CustomDrawer(userName: "Sahil", userRole: "Student"),

      body: SafeArea(
        child: Builder(
          builder: (BuildContext innerContext) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ⚠️ CUSTOM APP BAR
                    CustomAppBar(
                      onMenuPressed: () {
                        Scaffold.of(innerContext).openDrawer();
                      },
                    ),
                    const SizedBox(height: 20),

                    _buildSearchBar(),
                    const SizedBox(height: 25),

                    // Section 1: Classes Journey
                    _buildSectionHeader("Classes Journey", "All"),
                    const SizedBox(height: 15),
                    // ⚠️ YAHAN CONTEXT PASS KIYA HAI NAVIGATION KE LIYE
                    _buildJourneyCards(context),
                    const SizedBox(height: 25),

                    // Section 2: Promo Banner
                    _buildPromoBanner(context),
                    const SizedBox(height: 25),

                    // Section 3: Classes Teacher
                    _buildSectionHeader(
                      "Classes Teacher",
                      "All Teacher",
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllTeachersScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 15),
                    _buildTeacherList(),
                    const SizedBox(height: 25),

                    // Section 4: Classes Toppers
                    _buildSectionHeader(
                      "Classes Toppers",
                      "All Toppers",
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllToppersScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 15),
                    _buildTopperList(),
                    const SizedBox(height: 25),

                    // Section 5: Additional Courses
                    _buildSectionHeader("Additional Courses", "All Courses"),
                    const SizedBox(height: 15),
                    _buildCourseList(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDERS (Chhote chhote UI parts)
  // ==========================================

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const SizedBox(width: 15),
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 10),
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            Container(width: 1, height: 30, color: Colors.grey.shade300),
            IconButton(
              icon: const Icon(Icons.tune, color: Colors.grey),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String actionText, {
    VoidCallback? onActionTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          GestureDetector(
            onTap: onActionTap,
            child: Row(
              children: [
                Text(
                  actionText,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFFFFB300),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFFFB300),
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ⚠️ UPDATED JOURNEY CARDS WITH CURRICULUM
  Widget _buildJourneyCards(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          // 1. Exam Score
          _journeyCard(
            "Exam Score",
            Icons.analytics_outlined,
            const Color(0xFFFF8A65),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExamScoreScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 2. Assignment
          _journeyCard(
            "Assignment",
            Icons.assignment_outlined,
            const Color(0xFF4DD0E1),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AssignmentScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 3. Curriculum (⚠️ YAHAN LINK KIYA HAI NAYE PAGE KO)
          _journeyCard(
            "Curriculum",
            Icons.menu_book_outlined,
            const Color(0xFF81C784), // Green color for curriculum
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CurriculumScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 4. Timetable
          _journeyCard(
            "Timetable",
            Icons.calendar_month_outlined,
            const Color(0xFFBA68C8),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TimetableScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 5. Attendance
          _journeyCard(
            "Attendance",
            Icons.how_to_reg_outlined,
            const Color(0xFFFFB74D),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AttendanceScreen(), // ⚠️ YAHAN LINK KIYA
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 6. Fees
          _journeyCard(
            "Fees & Dues",
            Icons.payments_outlined,
            const Color(0xFFF06292),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const FeesScreen(), // ⚠️ YAHAN LINK KIYA
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 7. Digital Library
          _journeyCard(
            "Digital Library",
            Icons.local_library_outlined,
            const Color(0xFF64B5F6),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DigitalLibraryScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 15),

          // 8. Ask Doubt
          _journeyCard(
            "Ask Doubt",
            Icons.question_answer_outlined,
            const Color(0xFF9575CD),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AskDoubtScreen()),
              );
            },
          ),
          const SizedBox(width: 15),
          // 9. Feedback Card
          _journeyCard(
            "Feedback",
            Icons.rate_review_outlined,
            const Color(0xFF26A69A), // Teal Color
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const FeedbackListScreen(), // ⚠️ LINK HO GAYA
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _journeyCard(
    String title,
    IconData icon,
    Color bgColor, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        height: 80,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        width: double.infinity,
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFFFF8A65), Color(0xFFFFD54F)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      children: [
                        TextSpan(text: "Get Lifetime "),
                        TextSpan(
                          text: "Deal",
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Access to all on-demand courses",
                    style: TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF111827),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(110, 35),
                    ),
                    child: const Text(
                      "Redeem Now",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 10,
              bottom: 0,
              child: Image.network(
                'assets/images/Student_Image.png',
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeacherList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          _personCard(
            "Albert Flores",
            "Math 116",
            "https://i.pravatar.cc/150?img=11",
          ),
          const SizedBox(width: 15),
          _personCard(
            "Darrell Steward",
            "Bio 120",
            "https://i.pravatar.cc/150?img=12",
          ),
          const SizedBox(width: 15),
          _personCard(
            "Jane Cooper",
            "Phy 101",
            "https://i.pravatar.cc/150?img=5",
          ),
        ],
      ),
    );
  }

  Widget _personCard(String name, String subject, String imageUrl) {
    return Container(
      width: 130,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          CircleAvatar(radius: 30, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            subject,
            style: const TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildTopperList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          _topperCard(
            name: "Rahul Sharma",
            percentage: "98.5%",
            year: "2024",
            imageUrl: "https://i.pravatar.cc/150?img=14",
          ),
          const SizedBox(width: 15),
          _topperCard(
            name: "Priya Desai",
            percentage: "97.2%",
            year: "2023",
            imageUrl: "https://i.pravatar.cc/150?img=15",
          ),
          const SizedBox(width: 15),
          _topperCard(
            name: "Amit Patel",
            percentage: "96.8%",
            year: "2024",
            imageUrl: "https://i.pravatar.cc/150?img=9",
          ),
        ],
      ),
    );
  }

  Widget _topperCard({
    required String name,
    required String percentage,
    required String year,
    required String imageUrl,
  }) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
            backgroundColor: Colors.grey.shade200,
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            percentage,
            style: const TextStyle(
              color: Color(0xFF22C55E), // Green
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Batch of $year',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          _courseCard(
            "Introduction to Photography and Editing",
            "Eleanor Pena • 3 hr",
            "\$10.99",
            "\$32",
            "4.5 (2,960)",
            "Bestseller",
            "https://images.unsplash.com/photo-1542038784456-1ea8e935640e?q=80&w=2070&auto=format&fit=crop",
          ),
          const SizedBox(width: 20),
          _courseCard(
            "Mastering Public Speaking and Presentation",
            "Devon Lane • 1 hr",
            "\$12.99",
            "\$36",
            "4.8 (1,240)",
            "Top Author",
            "https://images.unsplash.com/photo-1552664730-d307ca884978?q=80&w=2070&auto=format&fit=crop",
          ),
        ],
      ),
    );
  }

  Widget _courseCard(
    String title,
    String subtitle,
    String price,
    String oldPrice,
    String rating,
    String badge,
    String imageUrl,
  ) {
    return SizedBox(
      width: 240,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageUrl,
              height: 130,
              width: 240,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    oldPrice,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    rating,
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badge == "Bestseller"
                  ? Colors.red.shade100
                  : Colors.orange.shade100,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              badge,
              style: TextStyle(
                color: badge == "Bestseller"
                    ? Colors.red.shade800
                    : Colors.orange.shade800,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

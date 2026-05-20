import 'package:flutter/material.dart';

// ⚠️ CUSTOM WIDGETS IMPORTS (Path ek baar check kar lena)
import 'package:frontend/core/widgets/custom_app_bar.dart';
import 'package:frontend/core/widgets/custom_drawer.dart';

// ⚠️ SCREENS IMPORTS
import 'package:frontend/features/teacher/screens/attendance_screen.dart';
import 'package:frontend/features/teacher/screens/attendance_class_list_screen.dart';
import 'package:frontend/features/teacher/screens/solve_doubts_screen.dart';
import 'package:frontend/features/teacher/screens/give_homework_screen.dart';
import 'package:frontend/features/teacher/screens/upload_marks_screen.dart'; // ⚠️ NAYA IMPORT
import 'package:frontend/features/teacher/screens/teacher_earnings_screen.dart';
import 'package:frontend/features/teacher/screens/teacher_lectures_screen.dart';
import 'package:frontend/features/teacher/screens/teacher_feedback_screen.dart'; // ⚠️ ADDED IMPORT

class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  // DYNAMIC GREETING LOGIC
  String _getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold ka base color transparent karenge taaki piche ka gradient dikhe
      backgroundColor: Colors.transparent,
      drawer: const CustomDrawer(userName: "Dr. Albert", userRole: "Teacher"),

      // ⚠️ PREMIUM SOFT GRADIENT BACKGROUND
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFFFF8E1), // Soft Amber/Golden Tint at Top
              const Color(0xFFF9FAFB), // Clean Light Grey at Bottom
            ],
            stops: const [
              0.0,
              0.35,
            ], // Golden tint sirf top 35% hisse me rahega
          ),
        ),
        child: SafeArea(
          child: Builder(
            builder: (BuildContext innerContext) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // === CUSTOM APP BAR ===
                      CustomAppBar(
                        onMenuPressed: () =>
                            Scaffold.of(innerContext).openDrawer(),
                      ),
                      const SizedBox(height: 25),

                      // === WELCOME HEADER ===
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(
                                    0xFFFFB300,
                                  ).withValues(alpha: 0.5),
                                  width: 2,
                                ), // Amber border
                              ),
                              child: const CircleAvatar(
                                radius: 26,
                                backgroundColor: Colors.white,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/150?img=11",
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${_getGreeting()}, Dr. Albert! 👋",
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF111827),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Department of Mathematics",
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 13,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      // === 1. MY PAYROLL & PERFORMANCE STATS ===
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          "My Performance & Payroll",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildStatsPanel(),

                      const SizedBox(height: 30),

                      // === 2. QUICK ACTIONS (Horizontal Scroll) ===
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          "Quick Actions",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildHorizontalTools(context),

                      const SizedBox(height: 30),

                      // === 3. NEXT CLASS ALERT ===
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          "Up Next",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildNextClassCard(
                        context,
                      ), // Context pass kiya navigation ke liye

                      const SizedBox(height: 30),

                      // === 4. TODAY's TIMELINE ===
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Today's Schedule",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            Text(
                              "View All",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildScheduleTimeline(),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildStatsPanel() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          // 💸 PAYMENT CARD (Dark Premium Highlight)
          _statCard(
            "Est. Earnings",
            "₹18,500",
            Icons.account_balance_wallet_rounded,
            const Color(0xFF22C55E),
            const Color(0xFFDCFCE7),
            isHighlight: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeacherEarningsScreen(),
                ),
              );
            },
          ),
          // 📅 ATTENDANCE CARD
          _statCard(
            "Total Lectures",
            "24 / 26",
            Icons.co_present_rounded,
            const Color(0xFF3B82F6),
            const Color(0xFFDBEAFE),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeacherLecturesScreen(),
                ),
              );
            },
          ),
          // 🔴 DOUBTS CARD
          _statCard(
            "Pending Doubts",
            "05",
            Icons.question_answer_rounded,
            const Color(0xFFF59E0B),
            const Color(0xFFFEF3C7),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SolveDoubtsScreen(),
                ),
              );
            },
          ),
          // 📝 FEEDBACK CARD
          _statCard(
            "Feedbacks",
            "4.8",
            Icons.reviews_rounded,
            const Color(0xFF8B5CF6),
            const Color(0xFFEDE9FE),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeacherFeedbackScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ⚠️ FIXED: Added onTap parameter and Wrapped with GestureDetector
  Widget _statCard(
    String title,
    String value,
    IconData icon,
    Color iconColor,
    Color bgColor, {
    bool isHighlight = false,
    VoidCallback? onTap, // DEFINED PARAMETER
  }) {
    return GestureDetector(
      // WRAPPED WITH GESTURE DETECTOR
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isHighlight ? const Color(0xFF111827) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isHighlight ? Colors.transparent : Colors.grey.shade200,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isHighlight ? iconColor.withValues(alpha: 0.2) : bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(height: 15),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isHighlight ? Colors.white : const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isHighlight ? Colors.white70 : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalTools(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          _horizontalActionIcon(
            context,
            "Mark\nAttendance",
            Icons.fact_check_outlined,
            const Color(0xFF10B981),
            badgeCount: 0,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AttendanceClassListScreen(),
                ),
              );
            },
          ),
          _horizontalActionIcon(
            context,
            "Solve\nDoubts",
            Icons.chat_bubble_outline_rounded,
            const Color(0xFFF43F5E),
            badgeCount: 5,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SolveDoubtsScreen(),
                ),
              );
            },
          ),
          _horizontalActionIcon(
            context,
            "Give\nHomework",
            Icons.drive_folder_upload_outlined,
            const Color(0xFF3B82F6),
            badgeCount: 0,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GiveHomeworkScreen(),
                ),
              );
            },
          ),
          _horizontalActionIcon(
            context,
            "Upload\nMarks",
            Icons.add_chart_rounded,
            const Color(0xFF8B5CF6),
            badgeCount: 0,
            onTap: () {
              // ⚠️ LINKED UPLOAD MARKS SCREEN
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UploadMarksScreen(),
                ),
              );
            },
          ),
          _horizontalActionIcon(
            context,
            "Leave\nReq.",
            Icons.event_busy_outlined,
            const Color(0xFFF59E0B),
            badgeCount: 2,
          ),
          _horizontalActionIcon(
            context,
            "Notice\nBoard",
            Icons.campaign_outlined,
            const Color(0xFF06B6D4),
            badgeCount: 0,
          ),
        ],
      ),
    );
  }

  // ADDED onTap CALLBACK
  Widget _horizontalActionIcon(
    BuildContext context,
    String label,
    IconData icon,
    Color color, {
    int badgeCount = 0,
    VoidCallback? onTap,
  }) {
    return Container(
      width: 85,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: GestureDetector(
        onTap: onTap ?? () {}, // Link click action
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
                if (badgeCount > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Text(
                        badgeCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextClassCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF1E293B), // Premium Slate Dark
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E293B).withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.redAccent.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.fiber_manual_record,
                  color: Colors.redAccent,
                  size: 10,
                ),
                SizedBox(width: 5),
                Text(
                  "Starts in 15 mins",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Calculus & Integration",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Batch 12-A (Science) • Room 304",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 20),

          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 15,
            children: [
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.access_time_filled,
                    color: Color(0xFFFFB300),
                    size: 16,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "10:00 AM - 11:30 AM",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TakeAttendanceScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300),
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Take Attendance",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleTimeline() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _timelineItem(
            "10:00 AM",
            "Calculus & Integration",
            "Batch 12-A",
            isActive: true,
          ),
          _timelineDivider(),
          _timelineItem("12:00 PM", "Trigonometry Basics", "Batch 11-B"),
          _timelineDivider(),
          _timelineItem("02:30 PM", "Doubt Solving", "Common Room"),
        ],
      ),
    );
  }

  Widget _timelineItem(
    String time,
    String title,
    String subtitle, {
    bool isActive = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 70,
          child: Text(
            time,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isActive ? const Color(0xFFFFB300) : Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 5),
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFFFB300)
                    : Colors.grey.shade200,
                shape: BoxShape.circle,
                border: isActive
                    ? Border.all(
                        color: const Color(0xFFFFB300).withValues(alpha: 0.3),
                        width: 4,
                      )
                    : null,
              ),
            ),
          ],
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: isActive ? Colors.black87 : Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _timelineDivider() {
    return Row(
      children: [
        const SizedBox(width: 81),
        Container(width: 2, height: 35, color: Colors.grey.shade100),
      ],
    );
  }
}

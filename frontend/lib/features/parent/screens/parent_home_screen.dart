import 'package:flutter/material.dart';

// ⚠️ CUSTOM WIDGETS
import 'package:frontend/core/widgets/custom_app_bar.dart';
import 'package:frontend/core/widgets/custom_drawer.dart';

// ⚠️ SCREENS IMPORTS
import 'package:frontend/features/student/screens/attendance_screen.dart';
import 'package:frontend/features/student/screens/fees_screen.dart';
import 'package:frontend/features/student/screens/exam_score_screen.dart';
import 'package:frontend/features/student/screens/timetable_screen.dart';

// ⚠️ NAYE SCREENS KE IMPORTS (Path verify kar lena)
import 'package:frontend/features/parent/screens/parent_services_screen.dart';
import 'package:frontend/core/widgets/all_teachers_screen.dart'; // Tera teachers wala screen
import 'package:frontend/core/screens/all_toppers_screen.dart'; // Tera toppers wala screen

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ⚠️ DRAWER
      drawer: const CustomDrawer(userName: "Mr. Sharma", userRole: "Parent"),

      body: SafeArea(
        child: Builder(
          builder: (BuildContext innerContext) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // === 1. CUSTOM APP BAR ===
                    CustomAppBar(
                      onMenuPressed: () {
                        Scaffold.of(innerContext).openDrawer();
                      },
                    ),
                    const SizedBox(height: 20),

                    // === 2. WELCOME HEADER ===
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Welcome Back, Parent!",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          Text(
                            "Monitoring Sahil's Academic Journey",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // === 3. ADVANCE PERFORMANCE TREND ===
                    _buildPerformanceTrend(),

                    const SizedBox(height: 25),

                    // === 4. QUICK CHILD STATS ===
                    _buildSectionHeader("Sahil's Overview", ""),
                    const SizedBox(height: 12),
                    _buildQuickStats(),

                    const SizedBox(height: 25),

                    // === 5. PROMOTIONAL BANNERS ===
                    _buildInstituteBanners(),

                    const SizedBox(height: 25),

                    // === 6. MAIN ACTION GRID (With All Services Link) ===
                    _buildSectionHeader(
                      "Management Tools",
                      "All Services",
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ParentServicesScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildParentGrid(context),

                    const SizedBox(height: 25),

                    // === 7. TOPPERS SECTION (Ab Upar Aa Gaya Hai) ===
                    _buildSectionHeader(
                      "Classes Toppers",
                      "View All",
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllToppersScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTopperList(),

                    const SizedBox(height: 25),

                    // === 8. TEACHERS SECTION (Ab Niche Chala Gaya Hai) ===
                    _buildSectionHeader(
                      "Classes Teachers",
                      "View All",
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllTeachersScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTeacherList(),

                    const SizedBox(height: 25),

                    // === 9. NOTICE BOARD ===
                    _buildSectionHeader("Official Notices", "View All"),
                    const SizedBox(height: 12),
                    _buildNoticeList(),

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

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(
    String title,
    String action, {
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
          if (action.isNotEmpty)
            GestureDetector(
              onTap: onActionTap,
              child: Text(
                action,
                style: const TextStyle(
                  color: Color(0xFFFFB300),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPerformanceTrend() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Performance Trend",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.trending_up, color: Colors.greenAccent),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBar(0.4, "July"),
              _buildBar(0.6, "Aug"),
              _buildBar(0.5, "Sept"),
              _buildBar(0.9, "Oct"),
              Column(
                children: [
                  const Text(
                    "92%",
                    style: TextStyle(
                      color: Color(0xFFFFB300),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    "Current Score",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double heightFactor, String label) {
    return Column(
      children: [
        Container(
          height: 60 * heightFactor,
          width: 12,
          decoration: BoxDecoration(
            color: const Color(0xFFFFB300),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildInstituteBanners() {
    return SizedBox(
      height: 140,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        physics: const BouncingScrollPhysics(),
        children: [
          _promoBanner(
            "Summer Camp 2024",
            "Registrations started for extra-curricular activities.",
            const Color(0xFFFF8A65),
          ),
          _promoBanner(
            "Topper's Talk",
            "Meet last year's JEE Rank 1 this Sunday.",
            const Color(0xFF4DD0E1),
          ),
        ],
      ),
    );
  }

  Widget _promoBanner(String title, String sub, Color color) {
    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            sub,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(child: _statBox("Attendance", "88%", Colors.green)),
          const SizedBox(width: 15),
          Expanded(child: _statBox("Fees Status", "₹15k Due", Colors.red)),
        ],
      ),
    );
  }

  Widget _statBox(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParentGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: [
          _gridIcon(
            context,
            "Attendance",
            Icons.fact_check,
            const Color(0xFF81C784),
            const AttendanceScreen(),
          ),
          _gridIcon(
            context,
            "Fees",
            Icons.receipt_long,
            const Color(0xFFF06292),
            const FeesScreen(),
          ),
          _gridIcon(
            context,
            "Report",
            Icons.bar_chart,
            const Color(0xFF64B5F6),
            const ExamScoreScreen(),
          ),
          _gridIcon(
            context,
            "Schedule",
            Icons.calendar_month,
            const Color(0xFFBA68C8),
            const TimetableScreen(),
          ),
        ],
      ),
    );
  }

  Widget _gridIcon(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    Widget dest,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => dest),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // === TOPPERS SECTION WIDGETS ===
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
              color: Color(0xFF22C55E),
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

  // === TEACHERS SECTION WIDGETS ===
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

  // === NOTICE BOARD WIDGETS ===
  Widget _buildNoticeList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            _noticeRow("Diwali Holidays confirmed from 10th Nov."),
            const Divider(),
            _noticeRow("New session batches starting from January."),
          ],
        ),
      ),
    );
  }

  Widget _noticeRow(String msg) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: Color(0xFFFFB300)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              msg,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}

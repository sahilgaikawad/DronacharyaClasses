import 'package:flutter/material.dart';
// Screens Import
import 'package:frontend/features/admin/screens/student_management_screen.dart';
import 'package:frontend/features/admin/screens/teacher_management_screen.dart';
import 'package:frontend/features/admin/screens/fees_management_screen.dart';
import 'package:frontend/features/admin/screens/attendance_management_screen.dart';
import 'package:frontend/features/admin/screens/exam_management_screen.dart';
import 'package:frontend/features/admin/screens/study_material_screen.dart';
import 'package:frontend/features/admin/screens/notice_board_screen.dart';
import 'package:frontend/features/admin/screens/doubt_management_screen.dart';
import 'package:frontend/features/admin/screens/expense_management_screen.dart';
// ✅ NAYA IMPORT: Teacher Feedback
import 'package:frontend/features/admin/screens/teacher_feedback_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color softYellowBg = const Color(0xFFFFFDE7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildAdminDrawer(),
      extendBody: true,
      bottomNavigationBar: _buildModernNavbar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (c) => const StudentManagementScreen()),
        ),
        backgroundColor: primaryNavy,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Icon(Icons.add_rounded, color: goldenAmber, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              goldenAmber.withValues(alpha: 0.15),
              Colors.white,
              softYellowBg,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStatGrid(context),
                      const SizedBox(height: 30),
                      _buildSectionHeader("Institute Management"),
                      const SizedBox(height: 18),
                      _buildActionGrid(context), // ✅ 4x3 Expanded Grid
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSectionHeader("Live Operations"),
                          _buildLiveTag(),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _buildLiveList(context),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- 🛠️ EXPANDED 4-COLUMN GRID (Added 3rd Row) ---
  Widget _buildActionGrid(BuildContext context) {
    return Column(
      children: [
        // ROW 1
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _actionIcon(
              icon: Icons.person_add_rounded,
              label: "Student",
              color: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const StudentManagementScreen(),
                ),
              ),
            ),
            _actionIcon(
              icon: Icons.badge_rounded,
              label: "Teacher",
              color: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const TeacherManagementScreen(),
                ),
              ),
            ),
            _actionIcon(
              icon: Icons.auto_stories_rounded,
              label: "Notes",
              color: Colors.green,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => const StudyMaterialScreen()),
              ),
            ),
            _actionIcon(
              icon: Icons.assignment_turned_in_rounded,
              label: "Exams",
              color: Colors.redAccent,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => const ExamManagementScreen()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // ROW 2
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _actionIcon(
              icon: Icons.auto_awesome_motion_rounded,
              label: "Batches",
              color: goldenAmber,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const AttendanceManagementScreen(),
                ),
              ),
            ),
            _actionIcon(
              icon: Icons.campaign_rounded,
              label: "Notice",
              color: Colors.orange,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => const NoticeBoardScreen()),
              ),
            ),
            _actionIcon(
              icon: Icons.help_center_rounded,
              label: "Doubts",
              color: Colors.purple,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const DoubtManagementScreen(),
                ),
              ),
            ),
            _actionIcon(
              icon: Icons.account_balance_wallet_rounded,
              label: "Expense",
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const ExpenseManagementScreen(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // ROW 3 (✅ NEW LINE ADDED)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _actionIcon(
              icon: Icons.thumbs_up_down_rounded,
              label: "Feedback",
              color: Colors.pinkAccent,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const TeacherFeedbackScreen(),
                ),
              ),
            ),
            _actionIcon(
              icon: Icons.analytics_rounded,
              label: "Reports",
              color: Colors.blueGrey,
              onTap: () {},
            ),
            _actionIcon(
              icon: Icons.event_note_rounded,
              label: "Events",
              color: Colors.cyan,
              onTap: () {},
            ),
            _actionIcon(
              icon: Icons.settings_suggest_rounded,
              label: "Setup",
              color: Colors.brown,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _actionIcon({
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    double iconSize = (MediaQuery.of(context).size.width - 100) / 4;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: iconSize * 0.45),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }

  // --- Statistics, Header and Drawer (Baki widgets same rahenge) ---
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.notes_rounded, color: primaryNavy, size: 32),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              const SizedBox(width: 5),
              Text(
                "Owner Control",
                style: TextStyle(
                  color: primaryNavy,
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _gestureWrapper(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => const FeesManagementScreen()),
              ),
              child: _statCard(
                "Revenue",
                "₹12.4L",
                Icons.auto_graph_rounded,
                Colors.green,
              ),
            ),
            const SizedBox(width: 15),
            _gestureWrapper(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const StudentManagementScreen(),
                ),
              ),
              child: _statCard(
                "Students",
                "482",
                Icons.school_rounded,
                Colors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            _statCard(
              "Pending",
              "₹85.2K",
              Icons.receipt_long_rounded,
              Colors.redAccent,
            ),
            const SizedBox(width: 15),
            _gestureWrapper(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const AttendanceManagementScreen(),
                ),
              ),
              child: _statCard(
                "Batches",
                "Active",
                Icons.auto_awesome_motion_rounded,
                goldenAmber,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: (MediaQuery.of(context).size.width - 55) / 2,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: goldenAmber.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(icon, color: color, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: primaryNavy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveList(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 2,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (c) => const AttendanceManagementScreen()),
        ),
        child: Container(
          margin: const EdgeInsets.only(top: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: goldenAmber.withValues(alpha: 0.1)),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: softYellowBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.sensors_rounded, color: goldenAmber, size: 20),
            ),
            title: Text(
              "12th Std (A) - Physics",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: primaryNavy,
              ),
            ),
            subtitle: const Text(
              "Prof. R.K. Verma • Room 102",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernNavbar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.grid_view_rounded, 0, "Home"),
          _navItem(
            Icons.account_balance_wallet_rounded,
            1,
            "Payroll",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const FeesManagementScreen()),
            ),
          ),
          const SizedBox(width: 40),
          _navItem(Icons.forum_rounded, 2, "Chat"),
          _navItem(Icons.admin_panel_settings_rounded, 3, "Profile"),
        ],
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    int index,
    String label, {
    VoidCallback? onTap,
  }) {
    bool isSel = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedIndex = index);
        if (onTap != null) onTap();
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSel ? goldenAmber : Colors.grey.shade400,
            size: 26,
          ),
          if (isSel)
            Container(
              height: 4,
              width: 4,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                color: goldenAmber,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAdminDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: primaryNavy),
            accountName: const Text(
              "Sahil Owner",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text("owner@smartclass.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: goldenAmber,
              child: const Icon(Icons.person, color: Colors.white, size: 40),
            ),
          ),
          _drawerTile(
            Icons.people,
            "All Staff",
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => const TeacherManagementScreen(),
              ),
            ),
          ),
          _drawerTile(
            Icons.library_books_rounded,
            "Study Vault",
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const StudyMaterialScreen()),
            ),
          ),
          _drawerTile(
            Icons.quiz_rounded,
            "Doubt Hub",
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const DoubtManagementScreen()),
            ),
          ),
          _drawerTile(
            Icons.account_balance_wallet_rounded,
            "Expense Tracker",
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => const ExpenseManagementScreen(),
              ),
            ),
          ),
          _drawerTile(
            Icons.thumbs_up_down_rounded,
            "Feedback",
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const TeacherFeedbackScreen()),
            ),
          ),
          _drawerTile(
            Icons.payments_outlined,
            "Fees Records",
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const FeesManagementScreen()),
            ),
          ),
          const Spacer(),
          _drawerTile(Icons.logout, "Logout", () {}, color: Colors.red),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? primaryNavy),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildLiveTag() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.green.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Row(
      children: [
        Icon(Icons.fiber_manual_record, color: Colors.green, size: 10),
        SizedBox(width: 4),
        Text(
          "Active Now",
          style: TextStyle(
            color: Colors.green,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
  Widget _buildSectionHeader(String title) => Text(
    title,
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: primaryNavy,
    ),
  );
  Widget _gestureWrapper({
    required Widget child,
    required VoidCallback onTap,
  }) => GestureDetector(onTap: onTap, child: child);
}

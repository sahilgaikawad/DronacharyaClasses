import 'package:flutter/material.dart';

// ⚠️ TERA ACTUAL ATTENDANCE WALA PAGE IMPORT KARNA YAHAN
import 'package:frontend/features/teacher/screens/attendance_screen.dart'; // Apna path check kar lena

// 1. Data Model for Lectures
class Lecture {
  final String id;
  final String subject;
  final String batch;
  final String standard; // ⚠️ NAYA FIELD ADD KIYA HAI FILTER KE LIYE
  final String time;
  final String room;
  final bool isAttendanceTaken;

  Lecture({
    required this.id,
    required this.subject,
    required this.batch,
    required this.standard,
    required this.time,
    required this.room,
    required this.isAttendanceTaken,
  });
}

// 2. Main Screen
class AttendanceClassListScreen extends StatefulWidget {
  const AttendanceClassListScreen({super.key});

  @override
  State<AttendanceClassListScreen> createState() =>
      _AttendanceClassListScreenState();
}

class _AttendanceClassListScreenState extends State<AttendanceClassListScreen> {
  // ⚠️ Filter State
  String _selectedStandard = "All";
  final List<String> _standards = ["All", "11th Sci", "12th Sci", "12th Com"];

  // Dummy Data for Today's Lectures
  final List<Lecture> _todayLectures = [
    Lecture(
      id: "1",
      subject: "Calculus & Integration",
      batch: "Batch A",
      standard: "12th Sci",
      time: "10:00 AM - 11:30 AM",
      room: "Room 304",
      isAttendanceTaken: false, // Pending
    ),
    Lecture(
      id: "2",
      subject: "Trigonometry Basics",
      batch: "Batch B",
      standard: "11th Sci",
      time: "12:00 PM - 01:00 PM",
      room: "Room 102",
      isAttendanceTaken: true, // Completed
    ),
    Lecture(
      id: "3",
      subject: "Advanced Algebra",
      batch: "Batch C",
      standard: "12th Com",
      time: "02:30 PM - 04:00 PM",
      room: "Room 205",
      isAttendanceTaken: false, // Pending
    ),
    Lecture(
      id: "4",
      subject: "Physics: Optics",
      batch: "Batch A",
      standard: "12th Sci",
      time: "04:15 PM - 05:30 PM",
      room: "Lab 1",
      isAttendanceTaken: false, // Pending
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // ⚠️ Filter Logic
    List<Lecture> filteredLectures = _selectedStandard == "All"
        ? _todayLectures
        : _todayLectures.where((l) => l.standard == _selectedStandard).toList();

    // Analytics (Always show total stats, regardless of filter)
    int total = _todayLectures.length;
    int completed = _todayLectures.where((l) => l.isAttendanceTaken).length;
    int pending = total - completed;

    return Scaffold(
      backgroundColor: Colors.transparent, // Gradient ke liye
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Select Class",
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
      // ⚠️ PREMIUM SOFT GRADIENT BACKGROUND
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFFFF8E1), // Soft Amber Tint
              const Color(0xFFF9FAFB), // Grey Bottom
            ],
            stops: const [0.0, 0.4],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === 1. PREMIUM TOP HEADER SUMMARY ===
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827), // Dark Premium Slate Theme
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFB300).withValues(alpha: 0.1),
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
                        const Text(
                          "Today's Summary",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Icon(
                          Icons.analytics_rounded,
                          color: const Color(0xFFFFB300).withValues(alpha: 0.8),
                          size: 22,
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSummaryStat(
                          "Total",
                          total.toString(),
                          Colors.blue.shade400,
                        ),
                        Container(width: 1, height: 35, color: Colors.white24),
                        _buildSummaryStat(
                          "Completed",
                          completed.toString(),
                          const Color(0xFF10B981),
                        ),
                        Container(width: 1, height: 35, color: Colors.white24),
                        _buildSummaryStat(
                          "Pending",
                          pending.toString(),
                          const Color(0xFFFFB300),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // === 2. STANDARD FILTER CHIPS ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Filter by Class",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: _standards.map((std) {
                  bool isSelected = _selectedStandard == std;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ChoiceChip(
                      label: Text(std),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() => _selectedStandard = std);
                        }
                      },
                      backgroundColor: Colors.white,
                      selectedColor: const Color(0xFF111827),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.w600,
                        fontSize: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFF111827)
                              : Colors.grey.shade300,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 15),

            // === 3. LECTURE LIST (DARK CARDS) ===
            Expanded(
              child: filteredLectures.isEmpty
                  ? Center(
                      child: Text(
                        "No lectures found for $_selectedStandard",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 5,
                      ),
                      itemCount: filteredLectures.length,
                      itemBuilder: (context, index) {
                        return _buildDarkLectureCard(
                          filteredLectures[index],
                          context,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSummaryStat(String label, String value, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ⚠️ NAYA PREMIUM DARK CARD (Tera requested design)
  Widget _buildDarkLectureCard(Lecture lecture, BuildContext context) {
    bool isDone = lecture.isAttendanceTaken;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF1E293B), // Dark Slate Background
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
          // Upper Part: Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isDone
                      ? Colors.greenAccent.withValues(alpha: 0.2)
                      : Colors.redAccent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isDone ? Icons.check_circle : Icons.fiber_manual_record,
                      color: isDone ? Colors.greenAccent : Colors.redAccent,
                      size: 12,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isDone ? "Submitted" : "Action Required",
                      style: TextStyle(
                        color: isDone ? Colors.greenAccent : Colors.redAccent,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  lecture.standard,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Class Name & Details
          Text(
            lecture.subject,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "${lecture.batch} • ${lecture.room}",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white24), // Divider
          const SizedBox(height: 20),

          // Action Row
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 15,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.access_time_filled,
                    color: isDone
                        ? Colors.greenAccent
                        : const Color(0xFFFFB300),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    lecture.time,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              isDone
                  ? OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TakeAttendanceScreen(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.edit_note_rounded,
                        size: 18,
                        color: Colors.white70,
                      ),
                      label: const Text(
                        "View / Edit",
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.white24,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TakeAttendanceScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bolt_rounded, size: 18),
                      label: const Text(
                        "Mark Now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFB300), // Pop Amber
                        foregroundColor: Colors.black87,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// 1. Data Models
class AttendanceRecord {
  final String date;
  final String day;
  final String subject;
  final String status;
  final Color color;

  AttendanceRecord({
    required this.date,
    required this.day,
    required this.subject,
    required this.status,
    required this.color,
  });
}

class SubjectAttendance {
  final String name;
  final double percentage;
  final int totalClasses;
  final int attended;
  final Color color;

  SubjectAttendance({
    required this.name,
    required this.percentage,
    required this.totalClasses,
    required this.attended,
    required this.color,
  });
}

// 2. Main Screen
class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Dummy Data
  final List<SubjectAttendance> _subjectData = [
    SubjectAttendance(
      name: "Mathematics",
      percentage: 0.92,
      totalClasses: 40,
      attended: 37,
      color: const Color(0xFF4DD0E1),
    ),
    SubjectAttendance(
      name: "Physics",
      percentage: 0.75,
      totalClasses: 35,
      attended: 26,
      color: const Color(0xFFBA68C8),
    ),
    SubjectAttendance(
      name: "Chemistry",
      percentage: 0.88,
      totalClasses: 38,
      attended: 33,
      color: const Color(0xFF81C784),
    ),
    SubjectAttendance(
      name: "English",
      percentage: 0.65,
      totalClasses: 30,
      attended: 19,
      color: const Color(0xFFE57373),
    ), // Danger Zone
  ];

  final List<AttendanceRecord> _recentAttendance = [
    AttendanceRecord(
      date: "14 Oct",
      day: "Wednesday",
      subject: "Punch In - 08:05 AM",
      status: "On Time",
      color: const Color(0xFF81C784),
    ),
    AttendanceRecord(
      date: "13 Oct",
      day: "Tuesday",
      subject: "Punch In - 08:15 AM",
      status: "Late",
      color: const Color(0xFFFFB300),
    ),
    AttendanceRecord(
      date: "12 Oct",
      day: "Monday",
      subject: "Punch In - 07:55 AM",
      status: "On Time",
      color: const Color(0xFF81C784),
    ),
    AttendanceRecord(
      date: "09 Oct",
      day: "Friday",
      subject: "No Punch Record",
      status: "Absent",
      color: const Color(0xFFE57373),
    ),
  ];

  final List<int> _presentDays = [1, 2, 5, 6, 7, 8, 12, 13, 14];
  final List<int> _lateDays = [13]; // Highlight late days
  final List<int> _absentDays = [9];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'Attendance',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === 1. GAMIFIED HERO CARD WITH STREAK ===
            _buildHeroCard(),

            // === 2. SUBJECT-WISE BREAKDOWN (NEW) ===
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
              child: Text(
                "Subject-wise Analysis",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            _buildSubjectList(),

            // === 3. CALENDAR OVERVIEW ===
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Monthly Overview",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  Text(
                    "Oct 2023",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _buildCalendarView(),

            // === 4. RECENT HISTORY ===
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
              child: Text(
                "Recent Logs",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            _buildRecentHistoryList(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildHeroCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // Main Card
          Container(
            padding: const EdgeInsets.fromLTRB(
              25,
              25,
              25,
              40,
            ), // Extra bottom padding for the streak badge
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                // Circular Progress
                SizedBox(
                  height: 110,
                  width: 110,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: 0.82, // 82% Overall
                        strokeWidth: 10,
                        backgroundColor: Colors.grey.shade100,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF81C784),
                        ), // Safe Green
                        strokeCap: StrokeCap.round,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "82%",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            "Overall",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 30),
                // Stats Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStatRow(
                        "Total Days",
                        "145",
                        Icons.calendar_month,
                        Colors.blue.shade400,
                      ),
                      const SizedBox(height: 12),
                      _buildStatRow(
                        "Present",
                        "119",
                        Icons.check_circle,
                        const Color(0xFF81C784),
                      ),
                      const SizedBox(height: 12),
                      _buildStatRow(
                        "Absent",
                        "26",
                        Icons.cancel,
                        const Color(0xFFE57373),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 🔥 Gamified Streak Badge Overlapping
          Positioned(
            bottom: -15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD54F), Color(0xFFFFB300)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text("🔥", style: TextStyle(fontSize: 18)),
                  SizedBox(width: 8),
                  Text(
                    "12 Day Streak! Keep it up!",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: iconColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectList() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: _subjectData.length,
        itemBuilder: (context, index) {
          final data = _subjectData[index];
          // Danger state logic (Below 75%)
          final isDanger = data.percentage < 0.75;

          return Container(
            width: 130,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isDanger ? const Color(0xFFFFF0F0) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDanger ? Colors.red.shade200 : Colors.grey.shade200,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 15),
                // Custom Mini Arc
                Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: data.percentage,
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: isDanger ? Colors.red.shade400 : data.color,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${data.attended}/${data.totalClasses}",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      "${(data.percentage * 100).toInt()}%",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDanger ? Colors.red.shade600 : data.color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCalendarView() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"].map((day) {
              return Text(
                day,
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 28, // 4 Weeks for clean UI
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 15,
            ),
            itemBuilder: (context, index) {
              int day = index + 1; // Simplification for UI
              bool isPresent = _presentDays.contains(day);
              bool isLate = _lateDays.contains(day);
              bool isAbsent = _absentDays.contains(day);

              Color bgColor = Colors.grey.shade50;
              Color textColor = Colors.grey.shade600;
              BoxBorder? border;

              if (isPresent && !isLate) {
                bgColor = const Color(
                  0xFF81C784,
                ).withValues(alpha: 0.2); // Green
                textColor = const Color(0xFF2E7D32);
              } else if (isAbsent) {
                bgColor = const Color(0xFFE57373).withValues(alpha: 0.2); // Red
                textColor = const Color(0xFFC62828);
              } else if (isLate) {
                bgColor = const Color(
                  0xFFFFB300,
                ).withValues(alpha: 0.2); // Yellow/Amber
                textColor = Colors.orange.shade800;
              } else if (day > 14) {
                // Future days
                bgColor = Colors.transparent;
                textColor = Colors.grey.shade400;
              } else {
                // Holiday/Weekend
                bgColor = Colors.grey.shade100;
              }

              return Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                  border: border,
                ),
                child: Center(
                  child: Text(
                    day.toString(),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 13,
                      fontWeight: isPresent || isAbsent || isLate
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 15),
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem("Present", const Color(0xFF81C784)),
              const SizedBox(width: 15),
              _buildLegendItem("Late", const Color(0xFFFFB300)),
              const SizedBox(width: 15),
              _buildLegendItem("Absent", const Color(0xFFE57373)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildRecentHistoryList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: _recentAttendance
            .map((record) => _buildHistoryCard(record))
            .toList(),
      ),
    );
  }

  Widget _buildHistoryCard(AttendanceRecord record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Elegant Date Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: record.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Text(
                  record.date.split(" ")[0],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: record.color,
                  ),
                ),
                Text(
                  record.date.split(" ")[1],
                  style: TextStyle(
                    color: record.color,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.day,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  record.subject,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // Status Text
          Text(
            record.status,
            style: TextStyle(
              color: record.color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

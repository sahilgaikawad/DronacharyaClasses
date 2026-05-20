import 'package:flutter/material.dart';

// 1. Data Model for Timetable
class TimeTableItem {
  final String startTime;
  final String endTime;
  final String subject;
  final String teacher;
  final String room;
  final Color color;
  final bool isBreak;
  final bool isLive;
  final double progress; // Live class kitni khatam hui (0.0 to 1.0)

  TimeTableItem({
    required this.startTime,
    required this.endTime,
    required this.subject,
    this.teacher = "",
    this.room = "",
    required this.color,
    this.isBreak = false,
    this.isLive = false,
    this.progress = 0.0,
  });
}

// 2. Main Screen
class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  // Calendar Strip Data
  final List<Map<String, String>> _weekDays = [
    {"day": "Mon", "date": "12"},
    {"day": "Tue", "date": "13"},
    {"day": "Wed", "date": "14"}, // Assume today is Wed
    {"day": "Thu", "date": "15"},
    {"day": "Fri", "date": "16"},
    {"day": "Sat", "date": "17"},
  ];
  int _selectedIndex = 2;

  // Dummy Schedule
  final List<TimeTableItem> _todaysSchedule = [
    TimeTableItem(
      startTime: "08:00 AM",
      endTime: "09:00 AM",
      subject: "Mathematics",
      teacher: "Dr. Albert Flores",
      room: "Room 101",
      color: Colors.grey.shade400, // Past class, so greyed out
    ),
    TimeTableItem(
      startTime: "09:15 AM",
      endTime: "10:15 AM",
      subject: "Physics Mechanics",
      teacher: "Dr. Jane Cooper",
      room: "Science Lab 2",
      // ⚠️ FIX: Purple hatake apni theme ka Amber/Yellow lagaya hai
      color: const Color(0xFFFFB300),
      isLive: true,
      progress: 0.6,
    ),
    TimeTableItem(
      startTime: "10:15 AM",
      endTime: "10:45 AM",
      subject: "Snack Break",
      color: Colors.grey.shade300,
      isBreak: true,
    ),
    TimeTableItem(
      startTime: "10:45 AM",
      endTime: "11:45 AM",
      subject: "Chemistry",
      teacher: "Mrs. Emily Chen",
      room: "Science Lab 1",
      color: const Color(0xFF81C784), // Soft Green
    ),
    TimeTableItem(
      startTime: "12:00 PM",
      endTime: "01:00 PM",
      subject: "English Literature",
      teacher: "Ms. Sophia Lee",
      room: "Room 204",
      color: const Color(0xFFFF8A65), // Soft Orange
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final liveClassIndex = _todaysSchedule.indexWhere(
      (element) => element.isLive,
    );
    final liveClass = liveClassIndex != -1
        ? _todaysSchedule[liveClassIndex]
        : null;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'My Schedule',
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
        actions: [
          IconButton(
            icon: const Icon(
              Icons.calendar_today_outlined,
              color: Colors.black87,
              size: 22,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === 1. HORIZONTAL DATE SELECTOR ===
          Container(
            color: const Color(0xFFFBFBFB),
            padding: const EdgeInsets.only(bottom: 15, top: 5),
            child: _buildDateSelector(),
          ),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // === 2. LIVE CLASS HERO CARD ===
                    if (liveClass != null) ...[
                      const Text(
                        "Ongoing Now",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildLiveHeroCard(liveClass),
                      const SizedBox(height: 25),
                    ],

                    // === 3. TIMELINE HEADER ===
                    const Text(
                      "Up Next",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // === 4. CONNECTED TIMELINE ===
                    ...List.generate(_todaysSchedule.length, (index) {
                      final item = _todaysSchedule[index];
                      final isPastOrLive = index <= liveClassIndex;

                      return _buildTimelineItem(
                        item: item,
                        isLast: index == _todaysSchedule.length - 1,
                        isDull: isPastOrLive && !item.isLive,
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildDateSelector() {
    return SizedBox(
      height: 75,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: _weekDays.length,
        itemBuilder: (context, index) {
          final isSelected = index == _selectedIndex;
          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: Container(
              width: 55,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF111827) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF111827)
                      : Colors.grey.shade300,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _weekDays[index]["day"]!,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.grey.shade300
                          : Colors.grey.shade600,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _weekDays[index]["date"]!,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLiveHeroCard(TimeTableItem liveClass) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // ⚠️ THEME GRADIENT (Amber to slightly lighter Amber)
        gradient: LinearGradient(
          colors: [liveClass.color, const Color(0xFFFFD54F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: liveClass.color.withValues(alpha: 0.3),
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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(
                    alpha: 0.1,
                  ), // Adjusted for better visibility on yellow
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.circle, color: Colors.redAccent, size: 10),
                    SizedBox(width: 5),
                    Text(
                      "LIVE NOW",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "${liveClass.startTime} - ${liveClass.endTime}",
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            liveClass.subject,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(Icons.person, color: Colors.black54, size: 16),
              const SizedBox(width: 5),
              Text(
                liveClass.teacher,
                style: const TextStyle(color: Colors.black87, fontSize: 13),
              ),
              const SizedBox(width: 15),
              const Icon(Icons.location_on, color: Colors.black54, size: 16),
              const SizedBox(width: 5),
              Text(
                liveClass.room,
                style: const TextStyle(color: Colors.black87, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Progress Bar
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: liveClass.progress,
                    backgroundColor: Colors.black.withValues(alpha: 0.1),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.black87,
                    ),
                    minHeight: 6,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              const Text(
                "20 mins left",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem({
    required TimeTableItem item,
    required bool isLast,
    required bool isDull,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left Side: Time
          SizedBox(
            width: 70,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                Text(
                  item.startTime,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: isDull ? Colors.grey.shade400 : Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // Middle: Line & Dot
          SizedBox(
            width: 30,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (!isLast)
                  Positioned(
                    top: 25,
                    bottom: -25,
                    child: Container(width: 2, color: Colors.grey.shade300),
                  ),
                Positioned(
                  top: 18,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: isDull
                          ? Colors.grey.shade300
                          : (item.isBreak ? Colors.grey.shade400 : item.color),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: (isDull || item.isBreak)
                              ? Colors.transparent
                              : item.color.withValues(alpha: 0.5),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right Side: Details Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Opacity(
                opacity: isDull ? 0.6 : 1.0,
                child: item.isBreak
                    ? _buildBreakBox(item)
                    : _buildClassBox(item),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassBox(TimeTableItem item) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: item.isLive ? item.color : Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.subject,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.person_outline, size: 14, color: Colors.grey.shade500),
              const SizedBox(width: 5),
              Text(
                item.teacher,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 14,
                color: Colors.grey.shade500,
              ),
              const SizedBox(width: 5),
              Text(
                item.room,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBreakBox(TimeTableItem item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.free_breakfast_outlined,
              color: Colors.grey.shade600,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              item.subject,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

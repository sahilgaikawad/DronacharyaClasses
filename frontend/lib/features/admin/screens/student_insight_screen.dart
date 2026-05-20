import 'package:flutter/material.dart';

class StudentInsightScreen extends StatefulWidget {
  final String studentName;
  const StudentInsightScreen({super.key, required this.studentName});

  @override
  State<StudentInsightScreen> createState() => _StudentInsightScreenState();
}

class _StudentInsightScreenState extends State<StudentInsightScreen>
    with SingleTickerProviderStateMixin {
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color successGreen = const Color(0xFF22C55E);
  final Color errorRed = const Color(0xFFEF4444);
  final Color iceWhite = const Color(0xFFF8FAFC);

  late TabController _tabController;
  String _selectedTimeFrame = "Monthly";

  @override
  void initState() {
    super.initState();
    // 2 Tabs handle karne ke liye
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      appBar: AppBar(
        title: Text(
          "${widget.studentName}'s Insight",
          style: TextStyle(
            color: primaryNavy,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: primaryNavy, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: primaryNavy,
          unselectedLabelColor: Colors.grey,
          indicatorColor: goldenAmber,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: "Attendance"),
            Tab(text: "Exam Results"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAttendanceTab(), // Pehla Tab
          _buildExamTab(), // Dusra Tab
        ],
      ),
    );
  }

  // --- 📅 ATTENDANCE TAB CONTENT ---
  Widget _buildAttendanceTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          _buildProfileHeader(),
          _buildStatsGrid(),
          _buildTimeFrameSelector(),
          _buildHistoryList(),
        ],
      ),
    );
  }

  // --- 📝 EXAM RESULTS TAB CONTENT ---
  Widget _buildExamTab() {
    // Dummy Data for Exams
    final List<Map<String, dynamic>> examResults = [
      {
        "subject": "Mathematics",
        "marks": "45",
        "total": "50",
        "date": "05 Apr",
        "teacher": "Prof. Verma",
        "status": "Passed",
      },
      {
        "subject": "Physics",
        "marks": "32",
        "total": "50",
        "date": "02 Apr",
        "teacher": "Prof. Khanna",
        "status": "Passed",
      },
      {
        "subject": "Chemistry",
        "marks": "18",
        "total": "50",
        "date": "28 Mar",
        "teacher": "Prof. Sahil",
        "status": "Failed",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: examResults.length,
      itemBuilder: (context, index) {
        final res = examResults[index];
        bool isFailed = res['status'] == "Failed";

        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
              ),
            ],
            border: isFailed
                ? Border.all(color: errorRed.withValues(alpha: 0.2))
                : null,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        res['subject'],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryNavy,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Teacher: ${res['teacher']} • ${res['date']}",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  _buildScoreDisplay(res['marks'], res['total']),
                ],
              ),
              const Divider(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _statusBadge(
                    res['status'],
                    isFailed ? errorRed : successGreen,
                  ),
                  // ✅ OWNER ACTION: Change Marks
                  TextButton.icon(
                    onPressed: () => _showEditMarksSheet(res),
                    icon: Icon(Icons.edit_square, size: 18, color: goldenAmber),
                    label: Text(
                      "Change Marks",
                      style: TextStyle(
                        color: goldenAmber,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // --- 🛠️ BOTTOM SHEET: MARKS EDIT KARNE KE LIYE ---
  void _showEditMarksSheet(Map<String, dynamic> res) {
    TextEditingController editController = TextEditingController(
      text: res['marks'],
    );
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 25,
          right: 25,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Update Score",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            Text(
              "Subject: ${res['subject']}",
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: editController,
              keyboardType: TextInputType.number,
              autofocus: true,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                prefixText: "New Marks: ",
                suffixText: "/ ${res['total']}",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Score updated successfully!")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryNavy,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "CONFIRM UPDATE",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- REUSABLE COMPONENTS ---

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/150?u=${widget.studentName}",
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.studentName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              Text(
                "Roll No: S101 | 12th Std - A",
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          _statCard("Overall", "92%", successGreen),
          const SizedBox(width: 15),
          _statCard("This Month", "18/22", goldenAmber),
          const SizedBox(width: 15),
          _statCard("Absents", "4", errorRed),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeFrameSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: ["Monthly", "Yearly", "All Time"].map((t) {
          bool isSel = _selectedTimeFrame == t;
          return GestureDetector(
            onTap: () => setState(() => _selectedTimeFrame = t),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: isSel ? primaryNavy : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                t,
                style: TextStyle(
                  color: isSel ? Colors.white : Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHistoryList() {
    final logs = [
      {"date": "10 April 2026", "status": "P", "lecture": "Lecture 1"},
      {"date": "09 April 2026", "status": "A", "lecture": "Lecture 1"},
      {"date": "08 April 2026", "status": "P", "lecture": "Lecture 1"},
      {"date": "07 April 2026", "status": "H", "lecture": "Holiday"},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        Color statusColor = log['status'] == "P"
            ? successGreen
            : (log['status'] == "A" ? errorRed : Colors.blue);

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    log['date']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primaryNavy,
                    ),
                  ),
                  Text(
                    log['lecture']!,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
              _statusBadge(
                log['status'] == "P"
                    ? "PRESENT"
                    : (log['status'] == "A" ? "ABSENT" : "HOLIDAY"),
                statusColor,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScoreDisplay(String marks, String total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: iceWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: marks,
              style: TextStyle(
                color: primaryNavy,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: "/$total",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}

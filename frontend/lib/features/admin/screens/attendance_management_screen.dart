import 'package:flutter/material.dart';

class AttendanceManagementScreen extends StatefulWidget {
  const AttendanceManagementScreen({super.key});

  @override
  State<AttendanceManagementScreen> createState() =>
      _AttendanceManagementScreenState();
}

class _AttendanceManagementScreenState
    extends State<AttendanceManagementScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color successGreen = const Color(0xFF22C55E);
  final Color errorRed = const Color(0xFFEF4444);

  // --- STATE VARIABLES ---
  String _selectedBatch = "12th Std - A";
  String _selectedLecture = "Lecture 1";
  DateTime _selectedDate = DateTime.now();

  final List<String> _batches = [
    "10th Std",
    "11th Std - B",
    "12th Std - A",
    "JEE Mains",
  ];
  final List<String> _lectures = [
    "Lecture 1",
    "Lecture 2",
    "Lecture 3",
    "Extra Class",
  ];

  final List<Map<String, dynamic>> _allStudents = [
    {
      "name": "Sahil Gupta",
      "id": "S101",
      "status": "P",
      "img": "11",
      "batch": "12th Std - A",
      "absentCount": 0,
      "phone": "9876543210",
    },
    {
      "name": "Priya Sharma",
      "id": "S102",
      "status": "P",
      "img": "5",
      "batch": "12th Std - A",
      "absentCount": 1,
      "phone": "9876543211",
    },
    {
      "name": "Aryan Khan",
      "id": "S103",
      "status": "A",
      "img": "12",
      "batch": "12th Std - A",
      "absentCount": 5,
      "phone": "9876543212",
    },
    {
      "name": "Sneha Patil",
      "id": "S104",
      "status": "P",
      "img": "4",
      "batch": "10th Std",
      "absentCount": 0,
      "phone": "9876543213",
    },
    {
      "name": "Rahul Verma",
      "id": "S105",
      "status": "A",
      "img": "8",
      "batch": "10th Std",
      "absentCount": 4,
      "phone": "9876543214",
    },
  ];

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: primaryNavy,
            onPrimary: Colors.white,
            onSurface: primaryNavy,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  void _markAll(String status) {
    setState(() {
      for (var s in _allStudents) {
        if (s['batch'] == _selectedBatch) {
          s['status'] = status;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> filteredList = _allStudents
        .where((s) => s['batch'] == _selectedBatch)
        .toList();
    int absentCount = filteredList.where((s) => s['status'] == "A").length;

    return Scaffold(
      backgroundColor: iceWhite,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            _buildAttendanceHeader(absentCount, filteredList.length),
            _buildControlPanel(),
            _buildBatchSelector(),
            _buildActionStrip(),
            Expanded(
              child: filteredList.isEmpty
                  ? const Center(child: Text("No students found"))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                      itemCount: filteredList.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) =>
                          _buildAttendanceCard(filteredList[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildSubmitFAB(),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: primaryNavy,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Column(
            children: [
              Text(
                "Attendance Master",
                style: TextStyle(
                  color: primaryNavy,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              Text(
                "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                style: TextStyle(
                  color: goldenAmber,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          _appBarIcon(Icons.calendar_month, onTap: () => _pickDate(context)),
        ],
      ),
    );
  }

  Widget _buildAttendanceHeader(int absents, int total) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Absent Today",
                style: TextStyle(color: Colors.white60, fontSize: 11),
              ),
              Text(
                "$absents / $total",
                style: TextStyle(
                  color: goldenAmber,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          _quickActionBtn(
            Icons.notification_important_rounded,
            "Send Alerts",
            errorRed,
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: _dropdownWrapper(
              child: DropdownButton<String>(
                value: _selectedLecture,
                isExpanded: true,
                underline: const SizedBox(),
                items: _lectures
                    .map(
                      (l) => DropdownMenuItem(
                        value: l,
                        child: Text(
                          l,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedLecture = v!),
              ),
            ),
          ),
          const SizedBox(width: 10),
          _iconActionBtn(
            Icons.beach_access_rounded,
            "Holiday",
            Colors.blue,
            () => _markAll("H"),
          ),
        ],
      ),
    );
  }

  Widget _buildBatchSelector() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _batches.length,
        itemBuilder: (context, index) {
          bool isSel = _selectedBatch == _batches[index];
          return GestureDetector(
            onTap: () => setState(() => _selectedBatch = _batches[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSel ? goldenAmber : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSel ? goldenAmber : Colors.grey.shade200,
                ),
              ),
              child: Text(
                _batches[index],
                style: TextStyle(
                  color: isSel ? Colors.white : primaryNavy,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionStrip() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "STUDENT LIST",
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.grey,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          Row(
            children: [
              _tinyActionBtn("All Present", successGreen, () => _markAll("P")),
              const SizedBox(width: 10),
              _tinyActionBtn("All Absent", errorRed, () => _markAll("A")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceCard(Map<String, dynamic> student) {
    String status = student['status'];
    bool isDefaulter = student['absentCount'] >= 3;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: status == "A"
              ? errorRed.withValues(alpha: 0.2)
              : Colors.grey.shade100,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // ✅ LINKED TO INSIGHT SCREEN
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) =>
                        StudentInsightScreen(studentName: student['name']),
                  ),
                ),
                child: CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?u=${student['name']}",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) =>
                          StudentInsightScreen(studentName: student['name']),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student['name'],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryNavy,
                          fontSize: 15,
                        ),
                      ),
                      if (isDefaulter)
                        Text(
                          "Frequent Absentee",
                          style: TextStyle(
                            color: errorRed,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              _statusToggle(student),
            ],
          ),
          if (status == "A") _buildContactActions(student),
        ],
      ),
    );
  }

  Widget _statusToggle(Map<String, dynamic> student) {
    return Row(
      children: ["P", "A", "H"].map((s) {
        bool isSel = student['status'] == s;
        Color color = s == "P"
            ? successGreen
            : (s == "A" ? errorRed : Colors.blue);
        return GestureDetector(
          onTap: () => setState(() => student['status'] = s),
          child: Container(
            margin: const EdgeInsets.only(left: 8),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isSel ? color : iceWhite,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              s,
              style: TextStyle(
                color: isSel ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContactActions(Map<String, dynamic> student) {
    return Column(
      children: [
        const Divider(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            _contactIcon(Icons.call, Colors.blue, "Call"),
            const SizedBox(width: 15),
            _contactIcon(Icons.chat_outlined, Colors.green, "WhatsApp"),
          ],
        ),
      ],
    );
  }

  Widget _dropdownWrapper({required Widget child}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: child,
  );
  Widget _appBarIcon(IconData icon, {VoidCallback? onTap}) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Icon(icon, color: primaryNavy, size: 18),
    ),
  );
  Widget _iconActionBtn(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
  Widget _quickActionBtn(IconData icon, String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
  Widget _tinyActionBtn(String label, Color color, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
  Widget _contactIcon(IconData icon, Color color, String label) => Row(
    children: [
      Icon(icon, size: 16, color: color),
      const SizedBox(width: 4),
      Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );

  Widget _buildSubmitFAB() {
    return FloatingActionButton.extended(
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: successGreen,
          content: const Text("Master Records Updated!"),
        ),
      ),
      backgroundColor: primaryNavy,
      icon: Icon(Icons.cloud_upload_rounded, color: goldenAmber),
      label: const Text(
        "UPDATE ATTENDANCE",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ✅ NEW SCREEN CLASS: StudentInsightScreen
class StudentInsightScreen extends StatefulWidget {
  final String studentName;
  const StudentInsightScreen({super.key, required this.studentName});

  @override
  State<StudentInsightScreen> createState() => _StudentInsightScreenState();
}

class _StudentInsightScreenState extends State<StudentInsightScreen> {
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color successGreen = const Color(0xFF22C55E);
  final Color errorRed = const Color(0xFFEF4444);
  String _selectedTimeFrame = "Monthly";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          "History: ${widget.studentName}",
          style: TextStyle(
            color: primaryNavy,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: primaryNavy),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(),
            _buildStatsGrid(),
            _buildTimeFrameSelector(),
            _buildHistoryList(),
          ],
        ),
      ),
    );
  }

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
          const SizedBox(width: 10),
          _statCard("Month", "18/22", goldenAmber),
          const SizedBox(width: 10),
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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  log['status'] == "P"
                      ? "PRESENT"
                      : (log['status'] == "A" ? "ABSENT" : "HOLIDAY"),
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

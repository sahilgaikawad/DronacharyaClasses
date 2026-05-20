import 'package:flutter/material.dart';

class DoubtManagementScreen extends StatefulWidget {
  const DoubtManagementScreen({super.key});

  @override
  State<DoubtManagementScreen> createState() => _DoubtManagementScreenState();
}

class _DoubtManagementScreenState extends State<DoubtManagementScreen> {
  // --- COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);

  // --- STATE ---
  String selectedStd = "10th";
  String? selectedTeacher;

  // --- TEACHER MAPPING ---
  final Map<String, List<String>> stdToTeachers = {
    "10th": ["Prof. Verma", "Prof. Khanna"],
    "11th": ["Prof. Sahil", "Prof. Rahul"],
    "12th": ["Prof. Mehta", "Prof. RK"],
  };

  // --- EXPANDED DUMMY DATA (Sab options ke liye data dal diya hai) ---
  final List<Map<String, dynamic>> _allDoubts = [
    // 10th Standard Doubts
    {
      "std": "10th",
      "teacher": "Prof. Verma",
      "student": "Sahil Gupta",
      "question": "Pythagoras Theorem samajh nahi aaya, please help!",
      "status": "Pending",
      "time": "1h ago",
      "subject": "Maths",
    },
    {
      "std": "10th",
      "teacher": "Prof. Khanna",
      "student": "Priya Sharma",
      "question": "Newton's 3rd Law ke real life examples kya hain?",
      "status": "Resolved",
      "time": "3h ago",
      "subject": "Physics",
      "ans": "Recoil of gun, swimming, and rocket propulsion.",
    },

    // 11th Standard Doubts
    {
      "std": "11th",
      "teacher": "Prof. Sahil",
      "student": "Amit Raj",
      "question": "Calculus ka basic formula list chahiye.",
      "status": "Pending",
      "time": "5h ago",
      "subject": "Maths",
    },
    {
      "std": "11th",
      "teacher": "Prof. Rahul",
      "student": "Suman V.",
      "question": "Journal Entries mein GST kaise calculate karein?",
      "status": "Resolved",
      "time": "2h ago",
      "subject": "Accounts",
      "ans": "Check Page 45 of the handbook for GST slabs.",
    },

    // 12th Standard Doubts
    {
      "std": "12th",
      "teacher": "Prof. Mehta",
      "student": "Karan J.",
      "question": "Economics: Demand curve shift kab hota hai?",
      "status": "Pending",
      "time": "30m ago",
      "subject": "Economics",
    },
    {
      "std": "12th",
      "teacher": "Prof. RK",
      "student": "Nisha P.",
      "question": "Organic Chemistry functional groups table?",
      "status": "Resolved",
      "time": "1d ago",
      "subject": "Chemistry",
      "ans": "I have uploaded the table in the Study Vault section.",
    },
  ];

  @override
  void initState() {
    super.initState();
    selectedTeacher = stdToTeachers[selectedStd]![0];
  }

  @override
  Widget build(BuildContext context) {
    // 🔍 Actual Filter Logic
    final filteredList = _allDoubts
        .where(
          (d) => d['std'] == selectedStd && d['teacher'] == selectedTeacher,
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: primaryNavy),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Doubt Hub",
          style: TextStyle(
            color: primaryNavy,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildTopSelectionPanel(),

          // Count Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "DOUBTS (${filteredList.length})",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: Colors.grey.shade500,
                    letterSpacing: 1,
                  ),
                ),
                Icon(Icons.sort_rounded, size: 16, color: Colors.grey.shade400),
              ],
            ),
          ),

          // Doubt Cards
          Expanded(
            child: Container(
              color: iceWhite,
              child: filteredList.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                      physics: const BouncingScrollPhysics(),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) =>
                          _buildDoubtCard(filteredList[index]),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopSelectionPanel() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "STANDARD",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: ["10th", "11th", "12th"].map((std) {
              bool isSel = selectedStd == std;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    selectedStd = std;
                    selectedTeacher = stdToTeachers[std]![0];
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSel ? primaryNavy : iceWhite,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSel ? primaryNavy : Colors.grey.shade200,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      std,
                      style: TextStyle(
                        color: isSel ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text(
            "ASSIGNED TEACHER",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: iceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedTeacher,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: primaryNavy,
                ),
                items: stdToTeachers[selectedStd]!
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(
                          t,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) => setState(() => selectedTeacher = val),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoubtCard(Map<String, dynamic> doubt) {
    bool isPending = doubt['status'] == "Pending";
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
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
                doubt['subject'].toString().toUpperCase(),
                style: TextStyle(
                  color: goldenAmber,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                  letterSpacing: 0.5,
                ),
              ),
              _statusBadge(doubt['status']),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            doubt['question'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: primaryNavy,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: primaryNavy.withValues(alpha: 0.05),
                child: Icon(Icons.person, size: 14, color: primaryNavy),
              ),
              const SizedBox(width: 8),
              Text(
                doubt['student'],
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => _showDetailSheet(doubt),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPending
                      ? primaryNavy
                      : Colors.green.withValues(alpha: 0.1),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minimumSize: const Size(90, 36),
                ),
                child: Text(
                  isPending ? "Solve" : "View",
                  style: TextStyle(
                    color: isPending ? Colors.white : Colors.green,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDetailSheet(Map<String, dynamic> doubt) {
    bool isResolved = doubt['status'] == "Resolved";
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(30),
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
            const SizedBox(height: 25),
            Text(
              "Doubt Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            const Divider(height: 40),
            Text(
              "QUESTION",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade400,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              doubt['question'],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 25),
            Text(
              "RESPONSE",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade400,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              doubt['ans'] ?? "No solution provided yet by the teacher.",
              style: TextStyle(
                fontSize: 15,
                color: isResolved ? Colors.black87 : Colors.redAccent,
                fontStyle: isResolved ? FontStyle.normal : FontStyle.italic,
              ),
            ),
            const SizedBox(height: 35),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "CLOSE DIALOG",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    bool isPending = status == "Pending";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: (isPending ? Colors.orange : Colors.green).withValues(
          alpha: 0.1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isPending ? Colors.orange : Colors.green,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_awesome_motion_rounded,
            size: 50,
            color: Colors.grey.shade200,
          ),
          const SizedBox(height: 15),
          Text(
            "No doubts for $selectedTeacher",
            style: TextStyle(
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

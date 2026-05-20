import 'package:flutter/material.dart';

// 1. Data Model for Student
class Student {
  final String id;
  final String name;
  final String rollNo;
  final String imageUrl;
  String status; // 'P' for Present, 'A' for Absent, 'L' for Leave

  Student({
    required this.id,
    required this.name,
    required this.rollNo,
    required this.imageUrl,
    this.status = 'P', // Default Present
  });
}

// 2. Main Screen
class TakeAttendanceScreen extends StatefulWidget {
  const TakeAttendanceScreen({super.key});

  @override
  State<TakeAttendanceScreen> createState() => _TakeAttendanceScreenState();
}

class _TakeAttendanceScreenState extends State<TakeAttendanceScreen> {
  // Dummy Class List
  final List<Student> _students = [
    Student(
      id: "1",
      name: "Sahil Sharma",
      rollNo: "12-A-01",
      imageUrl: "https://i.pravatar.cc/150?img=11",
    ),
    Student(
      id: "2",
      name: "Priya Desai",
      rollNo: "12-A-02",
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
    Student(
      id: "3",
      name: "Rahul Verma",
      rollNo: "12-A-03",
      imageUrl: "https://i.pravatar.cc/150?img=12",
      status: 'A',
    ),
    Student(
      id: "4",
      name: "Ananya Singh",
      rollNo: "12-A-04",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
    Student(
      id: "5",
      name: "Amit Patel",
      rollNo: "12-A-05",
      imageUrl: "https://i.pravatar.cc/150?img=13",
      status: 'L',
    ),
    Student(
      id: "6",
      name: "Kavya Gupta",
      rollNo: "12-A-06",
      imageUrl: "https://i.pravatar.cc/150?img=10",
    ),
    Student(
      id: "7",
      name: "Vikram Malhotra",
      rollNo: "12-A-07",
      imageUrl: "https://i.pravatar.cc/150?img=15",
    ),
    Student(
      id: "8",
      name: "Sneha Kapoor",
      rollNo: "12-A-08",
      imageUrl: "https://i.pravatar.cc/150?img=16",
    ),
  ];

  // Helper getters for stats
  int get totalStudents => _students.length;
  int get presentCount => _students.where((s) => s.status == 'P').length;
  int get absentCount => _students.where((s) => s.status == 'A').length;

  void _markAllPresent() {
    setState(() {
      for (var student in _students) {
        // Sirf unhe Present karo jo leave (L) par nahi hain
        if (student.status != 'L') {
          student.status = 'P';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Take Attendance",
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
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),

      // STICKY BOTTOM BAR FOR SUBMIT
      bottomNavigationBar: _buildBottomSubmitBar(),

      body: Column(
        children: [
          // === 1. TOP CLASS INFO CARD ===
          _buildClassHeader(),

          // === 2. QUICK ACTIONS & STATS ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _statPill(
                      "P: $presentCount",
                      const Color(0xFF10B981),
                    ), // Green
                    const SizedBox(width: 10),
                    _statPill(
                      "A: $absentCount",
                      const Color(0xFFEF4444),
                    ), // Red
                  ],
                ),
                TextButton.icon(
                  onPressed: _markAllPresent,
                  icon: const Icon(
                    Icons.done_all,
                    size: 18,
                    color: Color(0xFF3B82F6),
                  ),
                  label: const Text(
                    "Mark All Present",
                    style: TextStyle(
                      color: Color(0xFF3B82F6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFDBEAFE),
                  ),
                ),
              ],
            ),
          ),

          // === 3. STUDENT LIST ===
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                return _buildStudentCard(_students[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildClassHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Batch 12-A (Science)",
                style: TextStyle(
                  color: Colors.blue.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                "Today, 10:00 AM",
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Calculus & Integration",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Total Students: $totalStudents",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _statPill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildStudentCard(Student student) {
    bool isLeave = student.status == 'L';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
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
          // Avatar
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.grey.shade100,
            backgroundImage: NetworkImage(student.imageUrl),
          ),
          const SizedBox(width: 15),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  "Roll: ${student.rollNo}",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          ),

          // Action Buttons
          if (isLeave)
            // If student applied for leave, show label instead of buttons
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: const Text(
                "On Leave",
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            // Quick Toggle Buttons
            Row(
              children: [
                _toggleButton(
                  title: "P",
                  isSelected: student.status == 'P',
                  activeColor: const Color(0xFF10B981), // Green
                  onTap: () => setState(() => student.status = 'P'),
                ),
                const SizedBox(width: 8),
                _toggleButton(
                  title: "A",
                  isSelected: student.status == 'A',
                  activeColor: const Color(0xFFEF4444), // Red
                  onTap: () => setState(() => student.status = 'A'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _toggleButton({
    required String title,
    required bool isSelected,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? activeColor : Colors.grey.shade300,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSubmitBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: () {
            // Submit Logic Here
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Attendance Submitted Successfully!"),
                backgroundColor: Colors.green,
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF111827), // Dark Premium
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 0,
          ),
          child: const Text(
            "Submit Attendance",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

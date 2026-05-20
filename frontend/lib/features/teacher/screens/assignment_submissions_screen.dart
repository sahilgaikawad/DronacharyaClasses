import 'package:flutter/material.dart';

// 1. Data Model for Student Submission
class StudentSubmission {
  final String id;
  final String name;
  final String rollNo;
  final String imageUrl;
  bool isSubmitted; // Editable state

  StudentSubmission({
    required this.id,
    required this.name,
    required this.rollNo,
    required this.imageUrl,
    this.isSubmitted = false,
  });
}

// 2. Main Screen
class AssignmentSubmissionsScreen extends StatefulWidget {
  final String assignmentTitle;

  const AssignmentSubmissionsScreen({super.key, required this.assignmentTitle});

  @override
  State<AssignmentSubmissionsScreen> createState() =>
      _AssignmentSubmissionsScreenState();
}

class _AssignmentSubmissionsScreenState
    extends State<AssignmentSubmissionsScreen> {
  // Dummy Student Data
  final List<StudentSubmission> _students = [
    StudentSubmission(
      id: "1",
      name: "Sahil Sharma",
      rollNo: "Roll No: 12",
      imageUrl: "https://i.pravatar.cc/150?img=11",
      isSubmitted: true,
    ),
    StudentSubmission(
      id: "2",
      name: "Priya Desai",
      rollNo: "Roll No: 18",
      imageUrl: "https://i.pravatar.cc/150?img=5",
      isSubmitted: false,
    ),
    StudentSubmission(
      id: "3",
      name: "Rahul Verma",
      rollNo: "Roll No: 22",
      imageUrl: "https://i.pravatar.cc/150?img=12",
      isSubmitted: false,
    ),
    StudentSubmission(
      id: "4",
      name: "Ananya Singh",
      rollNo: "Roll No: 05",
      imageUrl: "https://i.pravatar.cc/150?img=9",
      isSubmitted: true,
    ),
    StudentSubmission(
      id: "5",
      name: "Rohan Kapoor",
      rollNo: "Roll No: 31",
      imageUrl: "https://i.pravatar.cc/150?img=15",
      isSubmitted: false,
    ),
    StudentSubmission(
      id: "6",
      name: "Neha Gupta",
      rollNo: "Roll No: 14",
      imageUrl: "https://i.pravatar.cc/150?img=1",
      isSubmitted: false,
    ),
  ];

  // Function to toggle submission status
  void _toggleSubmission(int index) {
    setState(() {
      _students[index].isSubmitted = !_students[index].isSubmitted;
    });

    String status = _students[index].isSubmitted
        ? "Marked as Submitted"
        : "Reverted to Pending";
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${_students[index].name}: $status"),
        duration: const Duration(seconds: 1),
        backgroundColor: _students[index].isSubmitted
            ? const Color(0xFF10B981)
            : Colors.redAccent,
      ),
    );
  }

  // ⚠️ NAYA FUNCTION: ASSIGNMENT DETAILS DIKHANE KE LIYE
  void _showAssignmentDetails() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(25),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                widget.assignmentTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),

              // Meta Info Row
              Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: Colors.orange.shade700,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Due: Today, 11:59 PM",
                    style: TextStyle(
                      color: Colors.orange.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Icon(Icons.subject, size: 16, color: Colors.blue.shade700),
                  const SizedBox(width: 4),
                  Text(
                    "Calculus",
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Divider(color: Colors.grey.shade200),
              const SizedBox(height: 15),

              // Instructions
              const Text(
                "Instructions:",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Solve exercises 4.1 to 4.3 from the textbook. Upload clear pictures of your step-by-step solutions. Pay special attention to Question 5 and 7, as they carry extra marks for the upcoming unit test.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // Dummy Attachment Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.picture_as_pdf,
                      color: Colors.redAccent,
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Reference_Sheet.pdf",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            "1.2 MB",
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.download_rounded,
                        color: Colors.blue,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Close Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111827),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Close",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    int total = _students.length;
    int submitted = _students.where((s) => s.isSubmitted).length;
    int pending = total - submitted;
    double progress = total == 0 ? 0 : submitted / total;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Submissions",
              style: TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              widget.assignmentTitle,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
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
      body: Column(
        children: [
          // === 1. TOP STATS SUMMARY ===
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ⚠️ NAYA ROW: View Details Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Overview",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _showAssignmentDetails, // Opens bottom sheet
                      icon: const Icon(Icons.description_outlined, size: 16),
                      label: const Text(
                        "View Details",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF111827),
                        side: BorderSide(color: Colors.grey.shade300),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatColumn(
                      "Total",
                      total.toString(),
                      Colors.blue.shade600,
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.grey.shade200,
                    ),
                    _buildStatColumn(
                      "Submitted",
                      submitted.toString(),
                      const Color(0xFF10B981),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.grey.shade200,
                    ),
                    _buildStatColumn(
                      "Pending",
                      pending.toString(),
                      Colors.redAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade100,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      progress == 1.0
                          ? const Color(0xFF10B981)
                          : const Color(0xFFFFB300),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // === 2. STUDENT LIST ===
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                return _buildStudentCard(_students[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildStatColumn(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildStudentCard(StudentSubmission student, int index) {
    bool isDone = student.isSubmitted;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color(0xFF10B981).withValues(alpha: 0.3)
              : Colors.grey.shade200,
          width: isDone ? 1.5 : 1,
        ),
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
          // 1. Avatar
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(student.imageUrl),
            backgroundColor: Colors.grey.shade100,
          ),
          const SizedBox(width: 15),

          // 2. Name & Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  student.rollNo,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // 3. Action Checkbox/Button
          GestureDetector(
            onTap: () => _toggleSubmission(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isDone
                    ? const Color(0xFF10B981).withValues(alpha: 0.1)
                    : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDone
                      ? const Color(0xFF10B981)
                      : Colors.grey.shade300,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isDone
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: isDone
                        ? const Color(0xFF10B981)
                        : Colors.grey.shade400,
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isDone ? "Submitted" : "Mark Done",
                    style: TextStyle(
                      color: isDone
                          ? const Color(0xFF10B981)
                          : Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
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
}

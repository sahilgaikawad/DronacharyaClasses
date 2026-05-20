import 'package:flutter/material.dart';

// 1. Assignment Data Model
class AssignmentModel {
  final String id;
  final String title;
  final String subject;
  final String dueDate;
  final String status; // "Pending", "Submitted", "Overdue", "Graded"
  final IconData icon;
  final Color color;

  AssignmentModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.dueDate,
    required this.status,
    required this.icon,
    required this.color,
  });
}

// 2. Main Screen
class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  // Filter State
  String _selectedFilter = "All";
  final List<String> _filters = ["All", "Pending", "Submitted", "Overdue"];

  // Dummy Data
  final List<AssignmentModel> _allAssignments = [
    AssignmentModel(
      id: "1",
      title: "Trigonometry Worksheet",
      subject: "Mathematics",
      dueDate: "Tomorrow, 11:59 PM",
      status: "Pending",
      icon: Icons.calculate_outlined,
      color: const Color(0xFF4DD0E1),
    ),
    AssignmentModel(
      id: "2",
      title: "Chemical Reactions Lab",
      subject: "Science",
      dueDate: "Today, 5:00 PM",
      status: "Pending",
      icon: Icons.science_outlined,
      color: const Color(0xFF81C784),
    ),
    AssignmentModel(
      id: "3",
      title: "World War II Essay",
      subject: "History",
      dueDate: "Yesterday",
      status: "Overdue",
      icon: Icons.account_balance_outlined,
      color: const Color(0xFFF06292),
    ),
    AssignmentModel(
      id: "4",
      title: "Grammar & Punctuation",
      subject: "English",
      dueDate: "12 Oct 2023",
      status: "Graded",
      icon: Icons.menu_book_outlined,
      color: const Color(0xFFFF8A65),
    ),
    AssignmentModel(
      id: "5",
      title: "Physics Mechanics",
      subject: "Science",
      dueDate: "15 Oct 2023",
      status: "Submitted",
      icon: Icons.bolt_outlined,
      color: const Color(0xFFBA68C8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // ⚠️ YAHAN FIX KIYA HAI: Saare if statements me {} laga diye hain
    List<AssignmentModel> filteredAssignments = _allAssignments.where((item) {
      if (_selectedFilter == "All") {
        return true;
      }
      if (_selectedFilter == "Pending" && item.status == "Pending") {
        return true;
      }
      if (_selectedFilter == "Submitted" &&
          (item.status == "Submitted" || item.status == "Graded")) {
        return true;
      }
      if (_selectedFilter == "Overdue" && item.status == "Overdue") {
        return true;
      }
      return false;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'Assignments',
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === 1. TOP SUMMARY DASHBOARD ===
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildSummaryBox(
                    "Pending",
                    "2",
                    Colors.orange.shade100,
                    Colors.orange.shade800,
                    Icons.pending_actions,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildSummaryBox(
                    "Completed",
                    "14",
                    Colors.green.shade100,
                    Colors.green.shade800,
                    Icons.check_circle_outline,
                  ),
                ),
              ],
            ),
          ),

          // === 2. FILTER TABS ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: _buildFilterTabs(),
          ),
          const SizedBox(height: 15),

          // === 3. ASSIGNMENT LIST ===
          Expanded(
            child: filteredAssignments.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 60,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "No $_selectedFilter Assignments",
                          style: TextStyle(color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10.0,
                    ),
                    itemCount: filteredAssignments.length,
                    itemBuilder: (context, index) {
                      return _buildAssignmentCard(filteredAssignments[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSummaryBox(
    String title,
    String count,
    Color bgColor,
    Color textColor,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: textColor, size: 24),
              Text(
                count,
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = filter == _selectedFilter;

          return Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = filter),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF111827) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF111827)
                        : Colors.grey.shade300,
                  ),
                ),
                child: Center(
                  child: Text(
                    filter,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAssignmentCard(AssignmentModel assignment) {
    // Status Logic for Colors
    Color statusBgColor;
    Color statusTextColor;

    switch (assignment.status) {
      case "Pending":
        statusBgColor = Colors.orange.shade50;
        statusTextColor = Colors.orange.shade800;
        break;
      case "Submitted":
        statusBgColor = Colors.blue.shade50;
        statusTextColor = Colors.blue.shade800;
        break;
      case "Graded":
        statusBgColor = Colors.green.shade50;
        statusTextColor = Colors.green.shade800;
        break;
      case "Overdue":
        statusBgColor = Colors.red.shade50;
        statusTextColor = Colors.red.shade800;
        break;
      default:
        statusBgColor = Colors.grey.shade100;
        statusTextColor = Colors.grey.shade800;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Icon, Title, Subject, Status Badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: assignment.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(assignment.icon, color: assignment.color, size: 24),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      assignment.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      assignment.subject,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  assignment.status,
                  style: TextStyle(
                    color: statusTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Divider(color: Colors.grey.shade100, height: 1),
          const SizedBox(height: 12),

          // Row 2: Due Date & Action Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 14,
                    color: assignment.status == "Overdue"
                        ? Colors.red
                        : Colors.grey.shade600,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "Due: ${assignment.dueDate}",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: assignment.status == "Overdue"
                          ? Colors.red
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),

              // Conditional Action Button
              if (assignment.status == "Pending")
                SizedBox(
                  height: 30,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Upload document logic
                    },
                    icon: const Icon(Icons.upload_file, size: 14),
                    label: const Text("Submit", style: TextStyle(fontSize: 11)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF111827), // Dark button
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                  ),
                )
              else if (assignment.status == "Graded")
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(50, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    "View Grade",
                    style: TextStyle(
                      color: Color(0xFFFFB300),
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
  }
}

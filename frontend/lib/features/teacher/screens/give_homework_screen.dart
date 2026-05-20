import 'package:flutter/material.dart';
// ⚠️ NAVIGATION IMPORTS
import 'package:frontend/features/teacher/screens/assignment_submissions_screen.dart';
import 'package:frontend/features/teacher/screens/create_assignment_screen.dart'; // ⚠️ NAYA IMPORT

// 1. Data Model for Homework
class Homework {
  final String id;
  final String title;
  final String subject;
  final String batch;
  final String deadline;
  final int submittedCount;
  final int totalStudents;
  final bool isActive;

  const Homework({
    required this.id,
    required this.title,
    required this.subject,
    required this.batch,
    required this.deadline,
    required this.submittedCount,
    required this.totalStudents,
    required this.isActive,
  });

  // SAFE PROGRESS CALCULATION
  double get progress {
    if (totalStudents == 0) return 0.0;
    return (submittedCount / totalStudents).clamp(0.0, 1.0);
  }
}

// 2. Main Screen - SAFEST APPROACH USING DEFAULT TAB CONTROLLER & SCAFFOLD
class GiveHomeworkScreen extends StatelessWidget {
  const GiveHomeworkScreen({super.key});

  final List<Homework> _allHomework = const [
    Homework(
      id: "1",
      title: "Integration Practice Set 1",
      subject: "Calculus",
      batch: "Batch 12-A",
      deadline: "Today, 11:59 PM",
      submittedCount: 38,
      totalStudents: 45,
      isActive: true,
    ),
    Homework(
      id: "2",
      title: "Trigonometry Basics",
      subject: "Maths",
      batch: "Batch 11-B",
      deadline: "Tomorrow, 10:00 AM",
      submittedCount: 15,
      totalStudents: 40,
      isActive: true,
    ),
    Homework(
      id: "3",
      title: "Derivatives Mock Test",
      subject: "Calculus",
      batch: "Batch 12-A",
      deadline: "12 Oct, 2023",
      submittedCount: 44,
      totalStudents: 45,
      isActive: false,
    ),
    Homework(
      id: "4",
      title: "Algebra Equations",
      subject: "Maths",
      batch: "Batch 11-C",
      deadline: "10 Oct, 2023",
      submittedCount: 30,
      totalStudents: 30,
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    List<Homework> activeList = _allHomework.where((h) => h.isActive).toList();
    List<Homework> pastList = _allHomework.where((h) => !h.isActive).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1, // Slight shadow for distinction
          title: const Text(
            "Assignments",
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
          bottom: const TabBar(
            indicatorColor: Color(0xFFFFB300),
            indicatorWeight: 3,
            labelColor: Color(0xFF111827),
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            tabs: [
              Tab(text: "Active"),
              Tab(text: "Past Due"),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            // ⚠️ LINKED TO CREATE ASSIGNMENT SCREEN
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateAssignmentScreen(),
              ),
            );
          },
          backgroundColor: const Color(0xFF111827),
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text(
            "New",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        // DIRECT BODY RENDER
        body: TabBarView(
          children: [
            // TAB 1: ACTIVE
            _buildListView(context, activeList, isActiveTab: true),

            // TAB 2: PAST DUE
            _buildListView(context, pastList, isActiveTab: false),
          ],
        ),
      ),
    );
  }

  // --- STANDARD LIST BUILDER ---
  Widget _buildListView(
    BuildContext context,
    List<Homework> list, {
    required bool isActiveTab,
  }) {
    if (list.isEmpty) {
      return Center(
        child: Text(
          isActiveTab ? "No active assignments." : "No past assignments.",
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 15, left: 15, right: 15, bottom: 80),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return _buildHomeworkCard(context, list[index]); // Passed context here
      },
    );
  }

  // --- SIMPLE, CLEAN CARD UI ---
  Widget _buildHomeworkCard(BuildContext context, Homework hw) {
    Color statusColor = hw.isActive
        ? Colors.green.shade600
        : Colors.grey.shade600;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.assignment, color: statusColor, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hw.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${hw.subject} • ${hw.batch}",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Status Details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: Colors.orange.shade700,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Due: ${hw.deadline}",
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  "${hw.submittedCount}/${hw.totalStudents} Submitted",
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: hw.progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  hw.progress > 0.8
                      ? Colors.green.shade500
                      : Colors.amber.shade500,
                ),
                minHeight: 6,
              ),
            ),

            const SizedBox(height: 15),
            const Divider(height: 1),
            const SizedBox(height: 5),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Edit",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // ⚠️ NAVIGATION LOGIC TO SUBMISSIONS SCREEN
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AssignmentSubmissionsScreen(
                          assignmentTitle: hw.title,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "View Submissions",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

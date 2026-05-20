import 'package:flutter/material.dart';
// ⚠️ IMPORTANT: Purani wali feedback screen ko import karna zaroori hai
import 'package:frontend/features/student/screens/teacher_feedback_screen.dart';

// 1. Data Model
class FeedbackRequest {
  final String id;
  final String teacherName;
  final String subject;
  final String dateRequested;
  final String status; // "Pending", "Completed"
  final int ratingGiven; // 0 if Pending
  final String imageUrl;

  FeedbackRequest({
    required this.id,
    required this.teacherName,
    required this.subject,
    required this.dateRequested,
    required this.status,
    this.ratingGiven = 0,
    required this.imageUrl,
  });
}

// 2. Main Screen
class FeedbackListScreen extends StatefulWidget {
  const FeedbackListScreen({super.key});

  @override
  State<FeedbackListScreen> createState() => _FeedbackListScreenState();
}

class _FeedbackListScreenState extends State<FeedbackListScreen> {
  // Filter state
  String _selectedTab = "Pending";
  final List<String> _tabs = ["Pending", "Completed"];

  // Dummy Data (Backend se aayega real app me)
  final List<FeedbackRequest> _feedbackRequests = [
    FeedbackRequest(
      id: "F-101",
      teacherName: "Dr. Albert Flores",
      subject: "Mathematics",
      dateRequested: "Today, 10:00 AM",
      status: "Pending",
      imageUrl: "https://i.pravatar.cc/150?img=11",
    ),
    FeedbackRequest(
      id: "F-102",
      teacherName: "Mrs. Emily Chen",
      subject: "Chemistry",
      dateRequested: "Yesterday",
      status: "Pending",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
    FeedbackRequest(
      id: "F-099",
      teacherName: "Dr. Jane Cooper",
      subject: "Physics",
      dateRequested: "10 Oct 2023",
      status: "Completed",
      ratingGiven: 5,
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter Logic
    List<FeedbackRequest> filteredRequests = _feedbackRequests.where((item) {
      return item.status == _selectedTab;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'My Feedbacks',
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
        children: [
          // === 1. TOP TOGGLE TABS ===
          _buildToggleTabs(),

          // === 2. LIST VIEW ===
          Expanded(
            child: filteredRequests.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredRequests.length,
                    itemBuilder: (context, index) {
                      return _buildFeedbackCard(filteredRequests[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildToggleTabs() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: _tabs.map((tab) {
          bool isSelected = _selectedTab == tab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = tab),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    tab,
                    style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      color: isSelected ? Colors.black87 : Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _selectedTab == "Pending"
                ? Icons.assignment_turned_in_outlined
                : Icons.hourglass_empty_rounded,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 15),
          Text(
            _selectedTab == "Pending"
                ? "Hooray! No pending feedbacks."
                : "No completed feedbacks yet.",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            _selectedTab == "Pending"
                ? "You are all caught up."
                : "Your submitted feedback will appear here.",
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(FeedbackRequest request) {
    bool isPending = request.status == "Pending";

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(request.imageUrl),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.teacherName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${request.subject} • ${request.dateRequested}",
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Divider(color: Colors.grey.shade100, height: 1),
          const SizedBox(height: 15),

          // Bottom Action / Status
          if (isPending)
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                onPressed: () {
                  // ⚠️ YAHAN SE DIRECT FEEDBACK SCREEN KHULEGI
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeacherFeedbackScreen(
                        teacherName: request.teacherName,
                        subject: request.subject,
                        imageUrl: request.imageUrl,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300), // Theme Amber
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Give Feedback",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "You rated:",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < request.ratingGiven
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: index < request.ratingGiven
                          ? const Color(0xFFFFB300)
                          : Colors.grey.shade300,
                      size: 18,
                    );
                  }),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// 1. Data Model for Doubt
class DoubtTicket {
  final String id;
  final String studentName;
  final String imageUrl;
  final String subject;
  final String batch;
  final String time;
  final String question;
  bool isResolved;
  String? reply;

  DoubtTicket({
    required this.id,
    required this.studentName,
    required this.imageUrl,
    required this.subject,
    required this.batch,
    required this.time,
    required this.question,
    this.isResolved = false,
    this.reply,
  });
}

// 2. Main Screen
class SolveDoubtsScreen extends StatefulWidget {
  const SolveDoubtsScreen({super.key});

  @override
  State<SolveDoubtsScreen> createState() => _SolveDoubtsScreenState();
}

class _SolveDoubtsScreenState extends State<SolveDoubtsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Dummy Data for Doubts
  final List<DoubtTicket> _allDoubts = [
    DoubtTicket(
      id: "1",
      studentName: "Sahil Sharma",
      imageUrl: "https://i.pravatar.cc/150?img=11",
      subject: "Calculus",
      batch: "Batch 12-A",
      time: "10:30 AM",
      question:
          "Sir, I am unable to understand the second step of Integration by Parts in Q4. Can you please explain?",
      isResolved: false,
    ),
    DoubtTicket(
      id: "2",
      studentName: "Priya Desai",
      imageUrl: "https://i.pravatar.cc/150?img=5",
      subject: "Trigonometry",
      batch: "Batch 11-B",
      time: "Yesterday",
      question: "What is the formula for sin(A+B) when A=90?",
      isResolved: true,
      reply:
          "Hi Priya, when A=90, sin(90+B) = cos(B). Please check page 45 of your textbook for the proof.",
    ),
    DoubtTicket(
      id: "3",
      studentName: "Rahul Verma",
      imageUrl: "https://i.pravatar.cc/150?img=12",
      subject: "Algebra",
      batch: "Batch 12-C",
      time: "09:15 AM",
      question: "In the quadratic equation, why do we use the discriminant?",
      isResolved: false,
    ),
    DoubtTicket(
      id: "4",
      studentName: "Ananya Singh",
      imageUrl: "https://i.pravatar.cc/150?img=9",
      subject: "Calculus",
      batch: "Batch 12-A",
      time: "2 Days Ago",
      question: "Could you re-explain the concept of Limits?",
      isResolved: true,
      reply:
          "Sure Ananya. We will cover a quick revision of Limits in tomorrow's extra class at 4 PM. Make sure to attend.",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ⚠️ YE FUNCTION LIST KO REFRESH KAREGA JAB REPLY SEND HOGA
  void _refreshLists() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Filter Lists based on Tab
    List<DoubtTicket> pendingDoubts = _allDoubts
        .where((d) => !d.isResolved)
        .toList();
    List<DoubtTicket> resolvedDoubts = _allDoubts
        .where((d) => d.isResolved)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8), // Solid Premium Background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Solve Doubts",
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
            icon: const Icon(Icons.search_rounded, color: Colors.black87),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFFFB300),
          indicatorWeight: 3,
          labelColor: const Color(0xFF111827),
          unselectedLabelColor: Colors.grey.shade500,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Pending "),
                  if (pendingDoubts.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        pendingDoubts.length.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const Tab(text: "Resolved"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const BouncingScrollPhysics(),
        children: [
          // TAB 1: PENDING DOUBTS
          _buildDoubtList(pendingDoubts, isPendingTab: true),

          // TAB 2: RESOLVED DOUBTS
          _buildDoubtList(resolvedDoubts, isPendingTab: false),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildDoubtList(List<DoubtTicket> list, {required bool isPendingTab}) {
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isPendingTab
                  ? Icons.check_circle_outline_rounded
                  : Icons.chat_bubble_outline_rounded,
              size: 80,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 15),
            Text(
              isPendingTab
                  ? "Awesome! No pending doubts."
                  : "No resolved doubts yet.",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return DoubtCardWidget(
          ticket: list[index],
          onStatusChanged: _refreshLists,
        );
      },
    );
  }
}

// ⚠️ SIMPLE & BUG-FREE CARD WIDGET
class DoubtCardWidget extends StatelessWidget {
  final DoubtTicket ticket;
  final VoidCallback onStatusChanged;

  const DoubtCardWidget({
    super.key,
    required this.ticket,
    required this.onStatusChanged,
  });

  // ⚠️ DIALOG BOX FOR REPLY (Simplest and Safest approach)
  void _showReplyDialog(BuildContext context) {
    final TextEditingController replyController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false, // User ko cancel pe click karna hoga
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Reply to Student",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  "Question: ${ticket.question}",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: replyController,
                  maxLines: 4,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: "Type your explanation here...",
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFFFB300)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (replyController.text.trim().isEmpty) return;

                      // Update Data
                      ticket.reply = replyController.text.trim();
                      ticket.isResolved = true;

                      Navigator.pop(context); // Close Dialog
                      onStatusChanged(); // Refresh List

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Reply Sent Successfully!"),
                          backgroundColor: Color(0xFF10B981),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB300),
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Send Reply",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isPending = !ticket.isResolved;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- 1. Header (Student Info) ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(ticket.imageUrl),
                  backgroundColor: Colors.grey.shade100,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket.studentName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            "${ticket.batch} • ",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            ticket.subject,
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  ticket.time,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // --- 2. Question Area ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade50.withValues(alpha: 0.5),
              border: Border.symmetric(
                horizontal: BorderSide(color: Colors.red.shade100),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.help_outline_rounded,
                      color: Color(0xFFF43F5E),
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
                      "Question:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Color(0xFFF43F5E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  ticket.question,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          // --- 3. Action / Reply Area ---
          if (isPending)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      _showReplyDialog(context), // ⚠️ KHULEGA DIALOG
                  icon: const Icon(Icons.reply_rounded, size: 18),
                  label: const Text(
                    "Write a Reply",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111827),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50.withValues(alpha: 0.5),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        color: Colors.green.shade600,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Your Reply:",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.green.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ticket.reply ?? "",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade800,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

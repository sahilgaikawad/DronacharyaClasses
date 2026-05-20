import 'package:flutter/material.dart';

// 1. Data Model
class TeacherContact {
  final String name;
  final String subject;
  final String phone;
  final String imageUrl;

  TeacherContact({
    required this.name,
    required this.subject,
    required this.phone,
    required this.imageUrl,
  });
}

// 2. Main Screen
class TeacherContactScreen extends StatefulWidget {
  const TeacherContactScreen({super.key});

  @override
  State<TeacherContactScreen> createState() => _TeacherContactScreenState();
}

class _TeacherContactScreenState extends State<TeacherContactScreen> {
  // Search Controller
  final TextEditingController _searchController = TextEditingController();

  // Dummy Data
  final List<TeacherContact> _allTeachers = [
    TeacherContact(
      name: "Dr. Albert Flores",
      subject: "Mathematics",
      phone: "+91 98765 43210",
      imageUrl: "https://i.pravatar.cc/150?img=11",
    ),
    TeacherContact(
      name: "Mrs. Jane Cooper",
      subject: "Physics",
      phone: "+91 87654 32109",
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
    TeacherContact(
      name: "Mr. Darrell Steward",
      subject: "Chemistry",
      phone: "+91 76543 21098",
      imageUrl: "https://i.pravatar.cc/150?img=12",
    ),
    TeacherContact(
      name: "Ms. Esther Howard",
      subject: "Biology",
      phone: "+91 65432 10987",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
    TeacherContact(
      name: "Mr. Ronald Richards",
      subject: "English",
      phone: "+91 54321 09876",
      imageUrl: "https://i.pravatar.cc/150?img=13",
    ),
  ];

  List<TeacherContact> _filteredTeachers = [];

  @override
  void initState() {
    super.initState();
    _filteredTeachers = _allTeachers; // Shuru mein sab dikhenge
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Search Logic
  void _filterTeachers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredTeachers = _allTeachers;
      } else {
        _filteredTeachers = _allTeachers.where((teacher) {
          return teacher.name.toLowerCase().contains(query.toLowerCase()) ||
              teacher.subject.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  // Phone Dialer Logic
  void _callTeacher(String phoneNumber, String name) {
    // ⚠️ REAL APP LOGIC:
    // Phone dialer kholne ke liye tujhe pubspec.yaml me 'url_launcher' package dalna hoga.
    // Uska code kuch aisa hoga:
    // final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    // if (await canLaunchUrl(url)) { await launchUrl(url); }

    // Filhal testing ke liye SnackBar dikha rahe hain
    FocusScope.of(context).unfocus(); // Keyboard hide karne ke liye
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Connecting to $name ($phoneNumber)..."),
        backgroundColor: const Color(0xFF22C55E),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Teacher Directory",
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
      ),
      // Tap anywhere to hide keyboard
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // === 1. TOP HEADER & SEARCH BAR ===
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Contact Subject Teachers",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Call directly for any urgent queries regarding Sahil's performance.",
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                  const SizedBox(height: 20),

                  // Search TextField
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _filterTeachers,
                      decoration: const InputDecoration(
                        hintText: "Search by name or subject...",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        border: InputBorder.none,
                        icon: Icon(Icons.search, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // === 2. TEACHERS LIST ===
            Expanded(
              child: _filteredTeachers.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _filteredTeachers.length,
                      itemBuilder: (context, index) {
                        return _buildTeacherCard(_filteredTeachers[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildTeacherCard(TeacherContact teacher) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar with subtle border
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(teacher.imageUrl),
              backgroundColor: Colors.grey.shade100,
            ),
          ),
          const SizedBox(width: 15),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  teacher.name,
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
                  teacher.subject,
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  teacher.phone,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                ),
              ],
            ),
          ),

          // Direct Call Button
          GestureDetector(
            onTap: () => _callTeacher(teacher.phone, teacher.name),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(
                  0xFF22C55E,
                ).withValues(alpha: 0.1), // Light Green BG
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.call,
                color: Color(0xFF22C55E), // Solid Green Icon
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_search_rounded,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 15),
          Text(
            "No teachers found",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Try adjusting your search.",
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

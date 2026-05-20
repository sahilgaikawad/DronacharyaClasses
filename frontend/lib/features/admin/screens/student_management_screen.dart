import 'package:flutter/material.dart';

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key});

  @override
  State<StudentManagementScreen> createState() =>
      _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  // --- PREMIUM THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color softYellowBg = const Color(0xFFFFFDE7);

  // --- DATA MANAGEMENT ---
  String _selectedClass = "All Classes";
  final List<String> _classes = [
    "All Classes",
    "12-A Science",
    "11-B Commerce",
    "10th Std",
  ];

  // Master Data List
  final List<Map<String, dynamic>> _allStudents = [
    {
      "name": "Sahil Gupta",
      "class": "12-A Science",
      "parent": "Rajesh Gupta",
      "img": "11",
      "status": "Paid",
    },
    {
      "name": "Priya Sharma",
      "class": "11-B Commerce",
      "parent": "Sunita Sharma",
      "img": "5",
      "status": "Due",
    },
    {
      "name": "Aryan Khan",
      "class": "12-A Science",
      "parent": "Shahrukh Khan",
      "img": "12",
      "status": "Paid",
    },
    {
      "name": "Sneha Patil",
      "class": "10th Std",
      "parent": "Vijay Patil",
      "img": "4",
      "status": "Due",
    },
    {
      "name": "Rahul Verma",
      "class": "11-B Commerce",
      "parent": "Anil Verma",
      "img": "8",
      "status": "Paid",
    },
  ];

  List<Map<String, dynamic>> _filteredStudents = [];

  @override
  void initState() {
    super.initState();
    _filteredStudents = _allStudents;
  }

  // --- FILTER LOGIC ---
  void _filterData(String className) {
    setState(() {
      _selectedClass = className;
      if (className == "All Classes") {
        _filteredStudents = _allStudents;
      } else {
        _filteredStudents = _allStudents
            .where((student) => student['class'] == className)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(
              radius: 100,
              backgroundColor: goldenAmber.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCustomAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildTopAnalytics(),
                        const SizedBox(height: 25),
                        _buildClassFilter(),
                        const SizedBox(height: 20),
                        _buildStudentListHeader(),
                        _buildDynamicStudentList(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  // --- WIDGETS ---

  Widget _buildCustomAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: primaryNavy,
              size: 22,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            "Student Base",
            style: TextStyle(
              color: primaryNavy,
              fontWeight: FontWeight.w900,
              fontSize: 22,
            ),
          ),
          _appBarIcon(Icons.search_rounded),
        ],
      ),
    );
  }

  Widget _appBarIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Icon(icon, color: primaryNavy, size: 20),
    );
  }

  Widget _buildTopAnalytics() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: primaryNavy.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _analyticItem("Total", "${_allStudents.length}", Colors.white),
          _verticalDivider(),
          _analyticItem("New", "+45", goldenAmber),
          _verticalDivider(),
          _analyticItem("Left", "08", Colors.redAccent),
        ],
      ),
    );
  }

  Widget _analyticItem(String label, String value, Color valColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: valColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.white60,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() =>
      Container(height: 30, width: 1, color: Colors.white10);

  Widget _buildClassFilter() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _classes.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedClass == _classes[index];
          return GestureDetector(
            onTap: () => _filterData(_classes[index]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? goldenAmber : Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isSelected ? goldenAmber : Colors.grey.shade200,
                ),
              ),
              child: Text(
                _classes[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : primaryNavy,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStudentListHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 10, 25, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Directory • $_selectedClass",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
          Text(
            "${_filteredStudents.length} Students",
            style: TextStyle(
              color: goldenAmber,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicStudentList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _filteredStudents.length,
      itemBuilder: (context, index) => _studentCard(_filteredStudents[index]),
    );
  }

  Widget _studentCard(Map<String, dynamic> student) {
    bool isDue = student['status'] == "Due";
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildAvatar(student['img']),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      student['class'],
                      style: TextStyle(
                        color: goldenAmber,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              _circleAction(Icons.call, Colors.green),
              const SizedBox(width: 8),
              _buildPopupMenu(),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _parentInfo(student['parent']),
              _feeStatusBadge(isDue, student['status']),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String imgIndex) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundImage: NetworkImage(
            "https://i.pravatar.cc/150?img=$imgIndex",
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(radius: 5, backgroundColor: Colors.green),
          ),
        ),
      ],
    );
  }

  Widget _circleAction(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }

  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded, color: Colors.grey),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      itemBuilder: (context) => <PopupMenuEntry<String>>[
        const PopupMenuItem(value: "edit", child: Text("Edit Record")),
        const PopupMenuItem(value: "left", child: Text("Mark as Left")),
        const PopupMenuDivider(),
        const PopupMenuItem(
          value: "delete",
          child: Text("Delete", style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }

  Widget _parentInfo(String parentName) {
    return Row(
      children: [
        const Icon(Icons.family_restroom_rounded, size: 14, color: Colors.grey),
        const SizedBox(width: 6),
        Text(
          "Parent: $parentName",
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _feeStatusBadge(bool isDue, String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDue
            ? Colors.red.withValues(alpha: 0.1)
            : Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isDue ? Colors.red : Colors.green,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: goldenAmber.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddStudentSheet(context),
        backgroundColor: primaryNavy,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        icon: Icon(Icons.person_add_rounded, color: goldenAmber, size: 24),
        label: const Text(
          "New Admission",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // === 📝 FULL ADMISSION FORM (RE-ADDED ALL FIELDS) ===
  void _showAddStudentSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
        ),
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "New Admission",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const Divider(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _formTitle("Student Information"),
                    _customField("Full Name", Icons.person_outline),
                    _customField("Mobile / WhatsApp", Icons.phone_android),
                    _customField("Batch / Class", Icons.school_outlined),

                    const SizedBox(height: 20),

                    _formTitle("Guardian Information"),
                    _customField(
                      "Parent's Name",
                      Icons.family_restroom_outlined,
                    ),
                    _customField(
                      "Parent's Mobile",
                      Icons.contact_phone_outlined,
                    ),
                    _customField("Occupation", Icons.work_outline_rounded),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryNavy,
                        minimumSize: const Size(double.infinity, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        "Register Student",
                        style: TextStyle(
                          color: goldenAmber,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _formTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: goldenAmber,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _customField(String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          filled: true,
          fillColor: iceWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

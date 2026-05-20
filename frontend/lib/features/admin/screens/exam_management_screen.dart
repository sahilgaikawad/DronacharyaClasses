import 'package:flutter/material.dart';
import 'package:frontend/features/admin/screens/student_insight_screen.dart';

class ExamManagementScreen extends StatefulWidget {
  const ExamManagementScreen({super.key});

  @override
  State<ExamManagementScreen> createState() => _ExamManagementScreenState();
}

class _ExamManagementScreenState extends State<ExamManagementScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color successGreen = const Color(0xFF22C55E);

  // --- STATE ---
  bool _isConfigured = false;
  String _selectedBatch = "12th Std - A";
  String _selectedSubject = "Mathematics";
  String _selectedExamType = "Unit Test 1";
  String _historyFilter = "All";

  final TextEditingController _totalMarksController = TextEditingController(
    text: "50",
  );

  final List<String> _batches = [
    "10th Std",
    "11th Std - B",
    "12th Std - A",
    "JEE Mains",
  ];
  final List<String> _subjects = [
    "Mathematics",
    "Physics",
    "Chemistry",
    "Biology",
    "English",
  ];
  final List<String> _examTypes = [
    "Unit Test 1",
    "Unit Test 2",
    "Semester Exam",
    "Mock Test",
    "Algebra Basics",
  ];

  final List<Map<String, String>> _pastTests = [
    {
      "title": "Unit Test 1",
      "subject": "Mathematics",
      "batch": "12th Std - A",
      "date": "10 Mar",
      "std": "12th Std",
    },
    {
      "title": "Algebra Basics",
      "subject": "Mathematics",
      "batch": "10th Std",
      "date": "08 Mar",
      "std": "10th Std",
    },
    {
      "title": "Mock Test",
      "subject": "Physics",
      "batch": "11th Std - B",
      "date": "05 Mar",
      "std": "11th Std",
    },
  ];

  final List<Map<String, dynamic>> _students = [
    {
      "name": "Sahil Gupta",
      "id": "S101",
      "marks": TextEditingController(text: "15"),
      "img": "11",
    },
    {
      "name": "Priya Sharma",
      "id": "S102",
      "marks": TextEditingController(text: "00"),
      "img": "5",
    },
    {
      "name": "Aryan Khan",
      "id": "S103",
      "marks": TextEditingController(text: "00"),
      "img": "12",
    },
  ];

  @override
  void dispose() {
    _totalMarksController.dispose();
    for (var s in _students) {
      s['marks'].dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _isConfigured ? _buildMarksEntryView() : _buildSelectionView();
  }

  // --- VIEW 1: SELECTION ---
  Widget _buildSelectionView() {
    final filteredHistory = _historyFilter == "All"
        ? _pastTests
        : _pastTests.where((t) => t['std'] == _historyFilter).toList();

    return Scaffold(
      backgroundColor: iceWhite,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Exam Control Hub",
          style: TextStyle(color: primaryNavy, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: primaryNavy),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel("PREPARE NEW EXAM"),
            const SizedBox(height: 12),
            _buildNewTestCard(),
            const SizedBox(height: 35),
            _sectionLabel("EDIT PREVIOUS RECORDS"),
            const SizedBox(height: 12),
            _buildFilterChips(),
            const SizedBox(height: 15),
            if (filteredHistory.isEmpty)
              _buildEmptyState()
            else
              ...filteredHistory.map((test) => _buildPastTestTile(test)),
          ],
        ),
      ),
    );
  }

  // --- VIEW 2: MARKS ENTRY ---
  Widget _buildMarksEntryView() {
    return Scaffold(
      backgroundColor: iceWhite,
      appBar: AppBar(
        backgroundColor: primaryNavy,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => setState(() => _isConfigured = false),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$_selectedExamType - $_selectedSubject",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Batch: $_selectedBatch",
              style: TextStyle(
                color: goldenAmber,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildMaxMarksSettingsPanel(),
          _buildTableHead(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _students.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) =>
                  _buildMarkEntryRow(_students[index]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildSubmitBar(),
    );
  }

  Widget _buildMaxMarksSettingsPanel() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        // ✅ Fixed: withOpacity replaced with withValues
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // ✅ Fixed: withOpacity replaced with withValues
          CircleAvatar(
            backgroundColor: goldenAmber.withValues(alpha: 0.1),
            child: Icon(
              Icons.settings_suggest_rounded,
              color: goldenAmber,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          const Text(
            "Exam Out Of:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const Spacer(),
          Container(
            width: 80,
            height: 45,
            decoration: BoxDecoration(
              color: iceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: _totalMarksController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: primaryNavy,
                fontSize: 18,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "50",
                isDense: true,
              ),
              onChanged: (val) => setState(() {}),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarkEntryRow(Map<String, dynamic> student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        // ✅ Fixed: withOpacity replaced with withValues
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.deepPurple.shade50,
            child: Icon(Icons.person, color: Colors.deepPurple.shade200),
          ),
          const SizedBox(width: 15),
          Expanded(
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
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) =>
                          StudentInsightScreen(studentName: student['name']),
                    ),
                  ),
                  child: Text(
                    "Tap for insight",
                    style: TextStyle(
                      color: Colors.blue.shade600,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            "/ ${_totalMarksController.text}",
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 15),
          Container(
            width: 70,
            height: 50,
            decoration: BoxDecoration(
              color: iceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: student['marks'],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: successGreen,
                fontSize: 18,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "00",
                isDense: true,
              ),
              onChanged: (val) {
                int max = int.tryParse(_totalMarksController.text) ?? 100;
                if (val.isNotEmpty && (int.tryParse(val) ?? 0) > max) {
                  student['marks'].text = max.toString();
                  student['marks'].selection = TextSelection.fromPosition(
                    TextPosition(offset: student['marks'].text.length),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewTestCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        // ✅ Fixed: withOpacity replaced with withValues
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          _configDropdown(
            "Select Class Batch",
            _selectedBatch,
            _batches,
            (v) => setState(() => _selectedBatch = v!),
          ),
          const SizedBox(height: 15),
          _configDropdown(
            "Target Subject",
            _selectedSubject,
            _subjects,
            (v) => setState(() => _selectedSubject = v!),
          ),
          const SizedBox(height: 15),
          _configDropdown(
            "Examination Category",
            _selectedExamType,
            _examTypes,
            (v) => setState(() => _selectedExamType = v!),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: () => setState(() => _isConfigured = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryNavy,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text(
              "INITIALIZE ENTRY PANEL",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPastTestTile(Map<String, String> test) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        // ✅ Fixed: withOpacity replaced with withValues
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: goldenAmber.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(Icons.description_rounded, color: goldenAmber, size: 20),
        ),
        title: Text(
          test['title']!,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          "${test['batch']} • ${test['subject']}",
          style: const TextStyle(fontSize: 11),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: Colors.grey,
        ),
        onTap: () {
          setState(() {
            _selectedExamType = _examTypes.contains(test['title'])
                ? test['title']!
                : _examTypes.first;
            _selectedBatch = test['batch']!;
            _selectedSubject = test['subject']!;
            _isConfigured = true;
          });
        },
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ["All", "10th Std", "11th Std", "12th Std"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          bool isSel = _historyFilter == filters[index];
          return GestureDetector(
            onTap: () => setState(() => _historyFilter = filters[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSel ? primaryNavy : Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isSel ? primaryNavy : Colors.grey.shade200,
                ),
              ),
              child: Text(
                filters[index],
                style: TextStyle(
                  color: isSel ? Colors.white : Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _configDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    String safeValue = items.contains(value) ? value : items.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade500,
          ),
        ),
        DropdownButton<String>(
          value: safeValue,
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _sectionLabel(String text) => Text(
    text,
    style: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w900,
      color: Colors.grey.shade500,
      letterSpacing: 2,
    ),
  );
  Widget _buildEmptyState() => const Center(child: Text("No tests found"));
  Widget _buildTableHead() => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 15),
    child: Row(
      children: [
        Expanded(
          child: Text(
            "STUDENT PROFILE",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Colors.grey,
            ),
          ),
        ),
        Text(
          "MARK OBTAINED",
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Colors.grey,
          ),
        ),
      ],
    ),
  );

  Widget _buildSubmitBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 15, 25, 35),
      // ✅ Fixed: withOpacity replaced with withValues
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          setState(() => _isConfigured = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: successGreen,
              behavior: SnackBarBehavior.floating,
              content: const Text("Marks Published Successfully!"),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryNavy,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: const Text(
          "SAVE & BROADCAST RESULTS",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class StudentMark {
  final String id;
  final String name;
  final String rollNo;
  final String imageUrl;
  String currentMarks;

  StudentMark({
    required this.id,
    required this.name,
    required this.rollNo,
    required this.imageUrl,
    this.currentMarks = "",
  });
}

class UploadMarksScreen extends StatefulWidget {
  const UploadMarksScreen({super.key});

  @override
  State<UploadMarksScreen> createState() => _UploadMarksScreenState();
}

class _UploadMarksScreenState extends State<UploadMarksScreen> {
  String? _selectedStd;
  String? _selectedSubject;
  String? _selectedExam;
  final TextEditingController _totalMarksController = TextEditingController(
    text: "50",
  );
  bool _isConfigured = false;
  int _selectedTabIndex = 0;

  // ⚠️ DHAYAN DE: Values exact match honi chahiye (Maths vs Mathematics error fix)
  final List<String> _standards = ['10th Std', '11th Std', '12th Std'];
  final List<String> _subjects = ['Mathematics', 'Physics', 'Chemistry'];
  final List<String> _exams = [
    'Unit Test 1',
    'Unit Test 2',
    'Semester Exam',
    'Mock Exam',
    'Surprise Test',
  ];

  final List<Map<String, String>> _pastTests = [
    {
      "title": "Unit Test 1",
      "subject": "Mathematics",
      "std": "12th Std",
      "date": "12 March 2026",
    },
    {
      "title": "Mock Exam",
      "subject": "Physics",
      "std": "11th Std",
      "date": "05 March 2026",
    },
    {
      "title": "Surprise Test",
      "subject": "Chemistry",
      "std": "12th Std",
      "date": "01 March 2026",
    },
  ];

  final List<StudentMark> _students = [
    StudentMark(
      id: "1",
      name: "Sahil Sharma",
      rollNo: "Roll 12",
      imageUrl: "https://i.pravatar.cc/150?img=11",
      currentMarks: "45",
    ),
    StudentMark(
      id: "2",
      name: "Priya Desai",
      rollNo: "Roll 18",
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
    StudentMark(
      id: "3",
      name: "Rahul Verma",
      rollNo: "Roll 22",
      imageUrl: "https://i.pravatar.cc/150?img=12",
      currentMarks: "38",
    ),
    StudentMark(
      id: "4",
      name: "Ananya Singh",
      rollNo: "Roll 05",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
  ];

  @override
  void dispose() {
    _totalMarksController.dispose();
    super.dispose();
  }

  void _showPastTests() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select Past Test to Edit",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              ..._pastTests.map(
                (test) => ListTile(
                  leading: const Icon(
                    Icons.description_outlined,
                    color: Color(0xFFFFB300),
                  ),
                  title: Text(
                    "${test['title']} (${test['subject']})",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${test['std']} • ${test['date']}"),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () {
                    setState(() {
                      // ⚠️ FIX: Check kar rahe hain ki value list mein hai ya nahi
                      _selectedExam = _exams.contains(test['title'])
                          ? test['title']
                          : null;
                      _selectedSubject = _subjects.contains(test['subject'])
                          ? test['subject']
                          : null;
                      _selectedStd = _standards.contains(test['std'])
                          ? test['std']
                          : null;
                      _isConfigured = true;
                    });
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_isConfigured) {
      return _buildInitialSelectionPage();
    }
    return _buildMarksEntryList();
  }

  Widget _buildInitialSelectionPage() {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF3F4F6), Color(0xFFE5E7EB), Color(0xFFD1D5DB)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Marks Management",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
                const Text(
                  "Manage your student scores easily",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 30),

                _buildActionCard(
                  title: "New Exam Entry",
                  subtitle: "Create a new marksheet for a test",
                  icon: Icons.add_chart_rounded,
                  color: Colors.blue.shade700,
                  child: Column(
                    children: [
                      _buildDropdownField(
                        "Standard",
                        _standards,
                        _selectedStd,
                        (val) => setState(() => _selectedStd = val),
                      ),
                      const SizedBox(height: 15),
                      _buildDropdownField(
                        "Subject",
                        _subjects,
                        _selectedSubject,
                        (val) => setState(() => _selectedSubject = val),
                      ),
                      const SizedBox(height: 15),
                      _buildDropdownField(
                        "Exam Name",
                        _exams,
                        _selectedExam,
                        (val) => setState(() => _selectedExam = val),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _totalMarksController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Total Marks",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_selectedStd != null &&
                                _selectedSubject != null &&
                                _selectedExam != null) {
                              setState(() => _isConfigured = true);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF111827),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Start Entry",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _buildActionCard(
                  title: "Edit Past Records",
                  subtitle: "Modify marks for previous tests",
                  icon: Icons.history_rounded,
                  color: const Color(0xFFFFB300),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _showPastTests,
                      icon: const Icon(Icons.edit_note, color: Colors.black87),
                      label: const Text(
                        "View Past Tests",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Colors.black26),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.1),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Divider(),
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildMarksEntryList() {
    int enteredCount = _students.where((s) => s.currentMarks.isNotEmpty).length;
    double progress = enteredCount / _students.length;

    List<StudentMark> filteredStudents = _selectedTabIndex == 1
        ? _students.where((s) => s.currentMarks.isEmpty).toList()
        : _selectedTabIndex == 2
        ? _students.where((s) => s.currentMarks.isNotEmpty).toList()
        : _students;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${_selectedExam ?? ''} - ${_selectedSubject ?? ''}",
              style: const TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              _selectedStd ?? '',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black87,
            size: 20,
          ),
          onPressed: () => setState(() => _isConfigured = false),
        ),
      ),
      bottomNavigationBar: _buildBottomSubmitPanel(),
      body: Column(
        children: [
          _buildSummaryHeader(progress, enteredCount),
          _buildSegmentedControlTabs(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: filteredStudents.length,
              itemBuilder: (context, index) =>
                  _buildMarkEntryCard(filteredStudents[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
    String label,
    List<String> items,
    String? value,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: (value != null && items.contains(value))
                  ? value
                  : null, // ⚠️ ERROR PREVENTION
              isExpanded: true,
              hint: Text("Select $label"),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryHeader(double progress, int enteredCount) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _summaryItem("Students", _students.length.toString()),
              _summaryItem(
                "Total Marks",
                _totalMarksController.text,
                color: const Color(0xFFFFB300),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade100,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF10B981),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, {Color? color}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color ?? const Color(0xFF111827),
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildSegmentedControlTabs() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _tabItem(0, "All"),
          _tabItem(1, "Pending"),
          _tabItem(2, "Entered"),
        ],
      ),
    );
  }

  Widget _tabItem(int index, String label) {
    bool isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 5,
                    ),
                  ]
                : [],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? const Color(0xFF111827)
                  : Colors.grey.shade600,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMarkEntryCard(StudentMark student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(student.imageUrl),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  student.rollNo,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Container(
            width: 70,
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: TextField(
              controller: TextEditingController(text: student.currentMarks)
                ..selection = TextSelection.fromPosition(
                  TextPosition(offset: student.currentMarks.length),
                ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              onChanged: (val) {
                student.currentMarks = val;
                setState(() {});
              },
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText: "0",
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            "/${_totalMarksController.text}",
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSubmitPanel() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF111827),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Publish Marksheet",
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

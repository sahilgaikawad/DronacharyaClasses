import 'package:flutter/material.dart';

class TeacherFeedbackScreen extends StatefulWidget {
  const TeacherFeedbackScreen({super.key});

  @override
  State<TeacherFeedbackScreen> createState() => _TeacherFeedbackScreenState();
}

class _TeacherFeedbackScreenState extends State<TeacherFeedbackScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color successGreen = const Color(0xFF22C55E);
  final Color errorRed = const Color(0xFFEF4444);

  // --- FILTER STATES FOR SUBMISSIONS ---
  String _filterTeacher = "All Teachers";
  String _filterStudent = "All Students";

  // --- DATA ---
  final List<String> _standards = ["8th", "9th", "10th", "11th", "12th"];
  final List<String> _teachers = ["Prof. Verma", "Prof. Khanna", "Prof. Sahil"];
  final List<String> _students = [
    "All Students",
    "Sahil Gupta",
    "Priya Sharma",
    "Aryan Khan",
    "Amit Raj",
  ];

  final List<Map<String, dynamic>> _activeSessions = [
    {
      "teacher": "Prof. Sahil",
      "std": "12th",
      "status": "Live",
      "timeLeft": "2 Days",
    },
    {
      "teacher": "Prof. Verma",
      "std": "10th",
      "status": "Live",
      "timeLeft": "1 Day",
    },
  ];

  final List<Map<String, dynamic>> _allSubmissions = [
    {
      "student": "Sahil Gupta",
      "std": "12th",
      "teacher": "Prof. Sahil",
      "rating": 5,
      "msg": "Concept clear kar diye bhai!",
      "date": "Today",
    },
    {
      "student": "Priya Sharma",
      "std": "10th",
      "teacher": "Prof. Verma",
      "rating": 4,
      "msg": "Good teaching style.",
      "date": "Yesterday",
    },
    {
      "student": "Aryan Khan",
      "std": "12th",
      "teacher": "Prof. Sahil",
      "rating": 3,
      "msg": "Average session.",
      "date": "2 Days ago",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: iceWhite,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: primaryNavy,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Feedback Management",
            style: TextStyle(
              color: primaryNavy,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          bottom: TabBar(
            labelColor: primaryNavy,
            indicatorColor: goldenAmber,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: "Active Sessions"),
              Tab(text: "Submissions"),
            ],
          ),
        ),
        body: TabBarView(children: [_buildActiveTab(), _buildSubmissionsTab()]),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: primaryNavy,
          onPressed: () => _showInitiatePopup(),
          label: const Text(
            "NEW SESSION",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          icon: const Icon(Icons.add_rounded, color: Colors.white),
        ),
      ),
    );
  }

  // --- TAB 1: ACTIVE SESSIONS ---
  Widget _buildActiveTab() {
    return _activeSessions.isEmpty
        ? _buildEmptyState("No active feedback sessions.")
        : ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: _activeSessions.length,
            itemBuilder: (context, index) {
              final session = _activeSessions[index];
              return _cardWrapper(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: successGreen.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.sensors_rounded,
                      color: successGreen,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    session['teacher'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Class: ${session['std']} • Ends in ${session['timeLeft']}",
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete_sweep_rounded, color: errorRed),
                    onPressed: () =>
                        setState(() => _activeSessions.removeAt(index)),
                  ),
                ),
              );
            },
          );
  }

  // --- TAB 2: SUBMISSIONS WITH FILTERS (Teacher & Student) ---
  Widget _buildSubmissionsTab() {
    // 🔥 FILTER LOGIC
    final filteredData = _allSubmissions.where((s) {
      bool teacherMatch =
          _filterTeacher == "All Teachers" || s['teacher'] == _filterTeacher;
      bool studentMatch =
          _filterStudent == "All Students" || s['student'] == _filterStudent;
      return teacherMatch && studentMatch;
    }).toList();

    return Column(
      children: [
        // Filter UI
        Container(
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 15),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _dropdownLabel("Teacher"),
                    _simpleDropdown(
                      ["All Teachers", ..._teachers],
                      _filterTeacher,
                      (val) => setState(() => _filterTeacher = val!),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _dropdownLabel("Student"),
                    _simpleDropdown(
                      _students,
                      _filterStudent,
                      (val) => setState(() => _filterStudent = val!),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // List UI
        Expanded(
          child: filteredData.isEmpty
              ? _buildEmptyState("No reviews match your filter.")
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: filteredData.length,
                  itemBuilder: (context, index) {
                    final sub = filteredData[index];
                    return _cardWrapper(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                sub['student'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              _badge(sub['std'], goldenAmber),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Feedback for: ${sub['teacher']}",
                            style: TextStyle(
                              color: primaryNavy.withValues(alpha: 0.5),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(height: 25),
                          _starRow(sub['rating']),
                          const SizedBox(height: 10),
                          Text(
                            "\"${sub['msg']}\"",
                            style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              color: Colors.black87,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              sub['date'],
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  // --- POPUP FORM TO INITIATE ---
  void _showInitiatePopup() {
    String? tempT;
    String? tempS;
    int tempD = 1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setPopupState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 25,
            right: 25,
            top: 15,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "New Feedback Session",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 20),
              _dropdownLabel("Select Teacher"),
              _simpleDropdown(
                _teachers,
                tempT,
                (v) => setPopupState(() => tempT = v),
              ),
              const SizedBox(height: 15),
              _dropdownLabel("Target Standard"),
              _simpleDropdown(
                _standards,
                tempS,
                (v) => setPopupState(() => tempS = v),
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Duration (Days)",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Row(
                    children: [
                      _circleBtn(
                        Icons.remove,
                        () => setPopupState(() => tempD > 1 ? tempD-- : null),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          "$tempD",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      _circleBtn(Icons.add, () => setPopupState(() => tempD++)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryNavy,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    if (tempT != null && tempS != null) {
                      setState(
                        () => _activeSessions.insert(0, {
                          "teacher": tempT,
                          "std": tempS,
                          "status": "Live",
                          "timeLeft": "$tempD Days",
                        }),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "LAUNCH NOW",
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
      ),
    );
  }

  // --- UI COMPONENTS ---
  Widget _cardWrapper({required Widget child}) => Container(
    margin: const EdgeInsets.only(bottom: 15),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.02),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: child,
  );

  Widget _simpleDropdown(
    List<String> items,
    String? val,
    Function(String?) onCh,
  ) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    decoration: BoxDecoration(
      color: iceWhite,
      borderRadius: BorderRadius.circular(12),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: val,
        isExpanded: true,
        hint: const Text("Select", style: TextStyle(fontSize: 12)),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(fontSize: 12)),
              ),
            )
            .toList(),
        onChanged: onCh,
      ),
    ),
  );

  Widget _starRow(int rating) => Row(
    children: List.generate(
      5,
      (i) => Icon(
        i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
        color: goldenAmber,
        size: 16,
      ),
    ),
  );
  Widget _badge(String txt, Color col) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: col.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      txt,
      style: TextStyle(color: col, fontWeight: FontWeight.bold, fontSize: 10),
    ),
  );
  Widget _circleBtn(IconData i, VoidCallback t) => InkWell(
    onTap: t,
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: primaryNavy.withValues(alpha: 0.05),
        shape: BoxShape.circle,
      ),
      child: Icon(i, size: 16, color: primaryNavy),
    ),
  );
  Widget _dropdownLabel(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 5, left: 5),
    child: Text(
      t,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 11,
        color: Colors.grey,
      ),
    ),
  );
  Widget _buildEmptyState(String t) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.inbox_rounded, size: 40, color: Colors.grey.shade300),
        const SizedBox(height: 10),
        Text(t, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    ),
  );
}

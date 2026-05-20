import 'package:flutter/material.dart';

class TeacherManagementScreen extends StatefulWidget {
  const TeacherManagementScreen({super.key});

  @override
  State<TeacherManagementScreen> createState() =>
      _TeacherManagementScreenState();
}

class _TeacherManagementScreenState extends State<TeacherManagementScreen> {
  // --- COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);

  // --- FILTERS STATE ---
  String _selectedDuration = "1 Month";
  String _selectedClassFilter = "All Classes";
  DateTimeRange? _customDateRange;

  final List<String> _durations = [
    "1 Month",
    "3 Months",
    "6 Months",
    "1 Year",
    "Custom Date",
  ];
  final List<String> _classes = [
    "All Classes",
    "10th Std",
    "11th Std",
    "12th Std",
  ];

  // --- DUMMY DATA ---
  final List<Map<String, dynamic>> _teachers = [
    {
      "name": "Prof. R.K. Verma",
      "subject": "Physics",
      "lectures": 28,
      "rate": 1500,
      "rating": 4.8,
      "img": "1",
      "status": "In Class",
      "targetClass": "12th Std",
    },
    {
      "name": "Dr. Sneha Patil",
      "subject": "Maths",
      "lectures": 32,
      "rate": 1200,
      "rating": 4.9,
      "img": "2",
      "status": "Available",
      "targetClass": "10th Std",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      body: Stack(
        children: [
          Positioned(
            top: -50,
            left: -50,
            child: CircleAvatar(
              radius: 120,
              backgroundColor: goldenAmber.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                _buildAdvancedFilterSection(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildSectionHeader("Faculty Payroll Details"),
                        _buildTeacherList(),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildAddTeacherFAB(),
    );
  }

  Widget _buildAppBar() {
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
            "Staff Control",
            style: TextStyle(
              color: primaryNavy,
              fontWeight: FontWeight.w900,
              fontSize: 22,
            ),
          ),
          _appBarIcon(Icons.history_rounded),
        ],
      ),
    );
  }

  Widget _buildAdvancedFilterSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: primaryNavy.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _filterDropdown("Duration", _durations, (val) {
                if (val == "Custom Date") {
                  _selectCustomDate(context);
                } else {
                  setState(() => _selectedDuration = val!);
                }
              }, _selectedDuration),
              _filterDropdown(
                "Class",
                _classes,
                (val) => setState(() => _selectedClassFilter = val!),
                _selectedClassFilter,
              ),
            ],
          ),
          if (_selectedDuration == "Custom Date" && _customDateRange != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                "Range: ${_customDateRange!.start.day}/${_customDateRange!.start.month} - ${_customDateRange!.end.day}/${_customDateRange!.end.month}",
                style: TextStyle(
                  color: goldenAmber,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          const SizedBox(height: 15),
          const Divider(color: Colors.white10),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Expenses",
                    style: const TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "₹1,84,500",
                    style: TextStyle(
                      color: goldenAmber,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.analytics_rounded, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _selectCustomDate(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryNavy,
              onPrimary: Colors.white,
              onSurface: primaryNavy,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _customDateRange = picked;
        _selectedDuration = "Custom Date";
      });
    }
  }

  Widget _filterDropdown(
    String hint,
    List<String> items,
    Function(String?) onChanged,
    String currentVal,
  ) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentVal,
          dropdownColor: primaryNavy,
          icon: Icon(Icons.keyboard_arrow_down, color: goldenAmber, size: 18),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTeacherList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _teachers.length,
      itemBuilder: (context, index) => _teacherCard(_teachers[index]),
    );
  }

  // ✅ UPDATED TEACHER CARD (Back to Detailed View)
  Widget _teacherCard(Map<String, dynamic> teacher) {
    int totalSalary = teacher['lectures'] * teacher['rate'];
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?u=${teacher['img']}",
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teacher['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryNavy,
                      ),
                    ),
                    Text(
                      "${teacher['subject']} Specialist",
                      style: TextStyle(
                        color: goldenAmber,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: goldenAmber, size: 14),
                      Text(
                        " ${teacher['rating']}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    teacher['status'],
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Divider(height: 1),
          ),
          // 📊 DETAILED CALCULATION ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _payDetail("Total Lec", "${teacher['lectures']}"),
              _payDetail("Per Lec Rate", "₹${teacher['rate']}"),
              _payDetail("Total Amt", "₹$totalSalary", isTotal: true),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _actionBtn(
                  Icons.receipt_long,
                  "Logs",
                  Colors.grey.shade100,
                  primaryNavy,
                  () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _actionBtn(
                  Icons.payments_rounded,
                  "Pay Salary",
                  goldenAmber.withValues(alpha: 0.2),
                  Colors.brown,
                  () => _showPaymentForm(context, teacher['name'], totalSalary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _payDetail(String label, String val, {bool isTotal = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          val,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isTotal ? primaryNavy : Colors.black87,
          ),
        ),
      ],
    );
  }

  // ✅ COMPLETE HIRE FORM (Wapis Full Version)
  void _showHireTeacherSheet(BuildContext context) {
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
            Text(
              "Appoint New Faculty",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            const Divider(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _formTitle("Personal Details"),
                    _customField("Full Name", Icons.badge_outlined),
                    _customField("Mobile Number", Icons.phone_android),
                    _customField("Email Address", Icons.email_outlined),
                    const SizedBox(height: 10),
                    _formTitle("Professional Info"),
                    _customField("Subject Specialist", Icons.menu_book_rounded),
                    _customField(
                      "Target Classes (e.g. 10th, 12th)",
                      Icons.class_rounded,
                    ),
                    const SizedBox(height: 10),
                    _formTitle("Salary Setup"),
                    _customField(
                      "Per Lecture Rate (₹)",
                      Icons.payments_rounded,
                    ),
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
                        "Appoint Teacher",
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

  void _showPaymentForm(BuildContext context, String name, int amount) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 25,
          right: 25,
          top: 20,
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
              "Confirm Payment",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            Text(
              "Salary for $name",
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 25),
            _formLabel("Net Amount"),
            _customField(
              "₹ $amount",
              Icons.account_balance_wallet,
              isReadOnly: true,
            ),
            _formLabel("Transaction Mode"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ["Cash", "UPI", "Bank"]
                  .map((m) => ActionChip(label: Text(m), onPressed: () {}))
                  .toList(),
            ),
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
                "Process Payment",
                style: TextStyle(
                  color: goldenAmber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: primaryNavy,
            ),
          ),
          Icon(Icons.tune_rounded, size: 20, color: goldenAmber),
        ],
      ),
    );
  }

  Widget _actionBtn(
    IconData icon,
    String label,
    Color bg,
    Color txt,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: txt),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: txt,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customField(String hint, IconData icon, {bool isReadOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        readOnly: isReadOnly,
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

  Widget _formTitle(String text) => Padding(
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
  Widget _formLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 10),
    child: Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 12,
        color: primaryNavy,
      ),
    ),
  );
  Widget _appBarIcon(IconData icon) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Icon(icon, color: primaryNavy, size: 20),
  );

  Widget _buildAddTeacherFAB() {
    return FloatingActionButton.extended(
      onPressed: () => _showHireTeacherSheet(context),
      backgroundColor: primaryNavy,
      icon: Icon(Icons.person_add_alt_1, color: goldenAmber),
      label: const Text(
        "Hire Staff",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

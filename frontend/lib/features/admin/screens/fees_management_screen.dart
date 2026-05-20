import 'package:flutter/material.dart';

class FeesManagementScreen extends StatefulWidget {
  const FeesManagementScreen({super.key});

  @override
  State<FeesManagementScreen> createState() => _FeesManagementScreenState();
}

class _FeesManagementScreenState extends State<FeesManagementScreen> {
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color alertRed = const Color(0xFFEF4444);

  String _selectedBatch = "All Batches";
  final List<String> _batches = [
    "All Batches",
    "10th - Morning",
    "12th - Science",
    "JEE Crash Course",
  ];

  final List<Map<String, dynamic>> _defaulters = [
    {
      "name": "Rahul Sharma",
      "batch": "10th - Morning",
      "total": 25000,
      "pending": 12000,
      "dueDate": "15 Apr",
      "installments": "2/4",
    },
    {
      "name": "Priya Patil",
      "batch": "12th - Science",
      "total": 45000,
      "pending": 15000,
      "dueDate": "10 Apr",
      "installments": "3/4",
    },
    {
      "name": "Sahil Gupta",
      "batch": "10th - Morning",
      "total": 25000,
      "pending": 5000,
      "dueDate": "12 Apr",
      "installments": "4/4",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: CircleAvatar(
              radius: 200,
              backgroundColor: goldenAmber.withValues(alpha: 0.05),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                _buildRevenueSummary(),
                _buildFilterHeader(),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    physics: const BouncingScrollPhysics(),
                    itemCount: _defaulters.length,
                    itemBuilder: (context, index) =>
                        _buildFeeCard(_defaulters[index]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCollectFeeSheet(context), // ✅ General Collect Fee
        backgroundColor: primaryNavy,
        icon: const Icon(Icons.add_chart_rounded, color: Colors.white),
        label: const Text(
          "Collect Fees",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // === 💸 RECEIVE FEES FORM (FOR SPECIFIC STUDENT) ===
  void _showReceiveForm(BuildContext context, Map<String, dynamic> student) {
    TextEditingController amountController = TextEditingController();
    String selectedMode = "Cash";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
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
              "Receive Payment",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            Text(
              "Student: ${student['name']} | Pending: ₹${student['pending']}",
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 25),

            _formLabel("Amount Received (₹)"),
            _customField(
              "Enter Amount",
              Icons.payments_outlined,
              controller: amountController,
              isNumber: true,
            ),

            _formLabel("Payment Mode"),
            StatefulBuilder(
              builder: (context, setInternalState) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ["Cash", "UPI", "Cheque"]
                    .map(
                      (mode) => ChoiceChip(
                        label: Text(mode),
                        selected: selectedMode == mode,
                        onSelected: (val) =>
                            setInternalState(() => selectedMode = mode),
                        selectedColor: goldenAmber,
                        backgroundColor: iceWhite,
                        labelStyle: TextStyle(
                          color: selectedMode == mode
                              ? Colors.white
                              : primaryNavy,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            _formLabel("Remark / Note"),
            _customField(
              "e.g. Paid via GooglePay, 2nd installment",
              Icons.description_outlined,
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Logic: student['pending'] - amountController.text
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Payment of ₹${amountController.text} noted for ${student['name']}",
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryNavy,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                "Update Account",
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

  // === 📋 GENERAL COLLECT FEE SHEET ===
  void _showCollectFeeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(25),
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Direct Fee Entry",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryNavy,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Search student by name or ID to record payment",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            _customField("Search Student...", Icons.search),
            const Spacer(),
            const Center(
              child: Text(
                "Select student to continue",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- RE-USED WIDGETS ---
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: primaryNavy),
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            "Fees & Revenue",
            style: TextStyle(
              color: primaryNavy,
              fontWeight: FontWeight.w900,
              fontSize: 22,
            ),
          ),
          _appBarIcon(Icons.file_download_outlined),
        ],
      ),
    );
  }

  Widget _buildRevenueSummary() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: primaryNavy.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Total Outstanding Fees",
            style: TextStyle(
              color: Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "₹8,42,000",
            style: TextStyle(
              color: goldenAmber,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _summaryMiniStat(
                  "Collected",
                  "₹12.5L",
                  Colors.greenAccent,
                ),
              ),
              Container(height: 30, width: 1, color: Colors.white10),
              Expanded(
                child: _summaryMiniStat("This Month", "₹2.1L", Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.65,
              backgroundColor: Colors.white10,
              color: goldenAmber,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryMiniStat(String label, String val, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 10),
        ),
        Text(
          val,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Fee Defaulters",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: primaryNavy,
            ),
          ),
          _batchDropdown(),
        ],
      ),
    );
  }

  Widget _batchDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedBatch,
          icon: Icon(Icons.keyboard_arrow_down, color: goldenAmber, size: 18),
          style: TextStyle(
            color: primaryNavy,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          items: _batches
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _selectedBatch = v!),
        ),
      ),
    );
  }

  Widget _buildFeeCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: goldenAmber.withValues(alpha: 0.1),
                child: Icon(Icons.person_outline, color: goldenAmber),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryNavy,
                      ),
                    ),
                    Text(
                      data['batch'],
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.chat_outlined,
                  color: Colors.green,
                  size: 24,
                ),
                onPressed: () {},
              ),
            ],
          ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _feeStat("Total", "₹${data['total']}"),
              _feeStat("Pending", "₹${data['pending']}", color: alertRed),
              _feeStat("Due", data['dueDate']),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _cardBtn(
                  "History",
                  Colors.transparent,
                  primaryNavy,
                  () {},
                ),
              ),
              const SizedBox(width: 10),
              // ✅ LINKED RECEIVE BUTTON
              Expanded(
                child: _cardBtn(
                  "Receive",
                  goldenAmber.withValues(alpha: 0.2),
                  Colors.brown,
                  () => _showReceiveForm(context, data),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cardBtn(String label, Color bg, Color txt, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        elevation: 0,
        side: bg == Colors.transparent
            ? BorderSide(color: Colors.grey.shade200)
            : BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        label,
        style: TextStyle(color: txt, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  Widget _feeStat(String label, String val, {Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          val,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: color ?? primaryNavy,
          ),
        ),
      ],
    );
  }

  Widget _customField(
    String hint,
    IconData icon, {
    TextEditingController? controller,
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        filled: true,
        fillColor: iceWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _formLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 15),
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
}

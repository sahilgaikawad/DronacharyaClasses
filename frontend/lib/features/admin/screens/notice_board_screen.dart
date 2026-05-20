import 'package:flutter/material.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color errorRed = const Color(0xFFEF4444);

  // --- DUMMY DATA ---
  final List<Map<String, dynamic>> _notices = [
    {
      "title": "Holi Holiday Announcement",
      "desc":
          "The academy will remain closed on 15th March for Holi celebrations. Classes resume from 16th.",
      "date": "11 April, 2026",
      "type": "Important",
      "target": "All Batches",
    },
    {
      "title": "Unit Test Timetable Out",
      "desc":
          "Mathematics unit test scheduled for coming Sunday. Please check the vault for syllabus details.",
      "date": "10 April, 2026",
      "type": "Normal",
      "target": "12th Std - A",
    },
    {
      "title": "Urgent: Fees Reminder",
      "desc":
          "Last date to clear pending installments is 15th April. Kindly ignore if already paid.",
      "date": "08 April, 2026",
      "type": "Urgent",
      "target": "Pending Fees Students",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      appBar: _buildAppBar(),
      floatingActionButton: _buildAddNoticeButton(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopStats(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Text(
              "RECENT ANNOUNCEMENTS",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: Colors.grey.shade500,
                letterSpacing: 1.5,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const BouncingScrollPhysics(),
              itemCount: _notices.length,
              itemBuilder: (context, index) =>
                  _buildNoticeCard(_notices[index]),
            ),
          ),
        ],
      ),
    );
  }

  // --- 🛠️ CREATE NOTICE FORM ---
  void _showCreateNoticeSheet() {
    String selectedType = "Normal";
    String selectedTarget = "All Batches";
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 25,
            right: 25,
            top: 15,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 45,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  "Post New Notice",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: "Notice Title",
                    filled: true,
                    fillColor: iceWhite,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: descController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Description",
                    filled: true,
                    fillColor: iceWhite,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: _sheetLabelDropdown(
                        "Urgency",
                        selectedType,
                        ["Normal", "Important", "Urgent"],
                        (v) => setSheetState(() => selectedType = v!),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: _sheetLabelDropdown(
                        "Target",
                        selectedTarget,
                        ["All Batches", "10th Std", "12th Std"],
                        (v) => setSheetState(() => selectedTarget = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty) {
                      setState(() {
                        _notices.insert(0, {
                          "title": titleController.text,
                          "desc": descController.text,
                          "date": "Today",
                          "type": selectedType,
                          "target": selectedTarget,
                        });
                      });
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryNavy,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    "POST ANNOUNCEMENT",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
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

  // --- UI COMPONENTS ---

  Widget _buildNoticeCard(Map<String, dynamic> notice) {
    Color typeColor = notice['type'] == "Urgent"
        ? errorRed
        : (notice['type'] == "Important" ? goldenAmber : Colors.blue);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: typeColor.withValues(alpha: 0.1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: typeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  notice['type'].toUpperCase(),
                  style: TextStyle(
                    color: typeColor,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                notice['date'],
                style: const TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            notice['title'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: primaryNavy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            notice['desc'],
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              height: 1.4,
            ),
          ),
          const Divider(height: 30),
          Row(
            children: [
              Icon(Icons.groups_rounded, size: 16, color: Colors.grey.shade400),
              const SizedBox(width: 8),
              Text(
                "Sent to: ${notice['target']}",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade500,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: Colors.grey.shade300,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopStats() {
    return Container(
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("Total", _notices.length.toString()),
          Container(width: 1, height: 30, color: Colors.white24),
          _statItem("Today", "1"),
          Container(width: 1, height: 30, color: Colors.white24),
          _statItem(
            "Urgent",
            _notices.where((n) => n['type'] == 'Urgent').length.toString(),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String label, String val) => Column(
    children: [
      Text(
        val,
        style: TextStyle(
          color: goldenAmber,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(
        label,
        style: const TextStyle(
          color: Colors.white60,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );

  Widget _sheetLabelDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: iceWhite,
            borderRadius: BorderRadius.circular(15),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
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
      "Notice Board",
      style: TextStyle(
        color: primaryNavy,
        fontWeight: FontWeight.w900,
        fontSize: 20,
      ),
    ),
  );

  Widget _buildAddNoticeButton() => FloatingActionButton.extended(
    onPressed: _showCreateNoticeSheet,
    backgroundColor: goldenAmber,
    elevation: 5,
    icon: Icon(Icons.campaign_rounded, color: primaryNavy),
    label: Text(
      "NEW NOTICE",
      style: TextStyle(color: primaryNavy, fontWeight: FontWeight.bold),
    ),
  );
}

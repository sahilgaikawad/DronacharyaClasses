import 'package:flutter/material.dart';

class StudyMaterialScreen extends StatefulWidget {
  const StudyMaterialScreen({super.key});

  @override
  State<StudyMaterialScreen> createState() => _StudyMaterialScreenState();
}

class _StudyMaterialScreenState extends State<StudyMaterialScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color accentBlue = const Color(0xFF3B82F6);

  // --- STATE ---
  String _selectedBatch = "12th Std - A";
  String _activeCategory = "All"; // Filter state

  final List<String> _batches = [
    "10th Std",
    "11th Std",
    "12th Std - A",
    "JEE Mains",
  ];
  final List<String> _subjects = [
    "Mathematics",
    "Physics",
    "Chemistry",
    "English",
  ];
  final List<String> _categories = [
    "Notes",
    "Books",
    "Question Bank",
    "Assignment",
  ];

  final List<Map<String, dynamic>> _resources = [
    {
      "type": "pdf",
      "category": "Books",
      "title": "HC Verma Concepts of Physics",
      "subject": "Physics",
      "date": "10 Apr",
      "std": "12th Std - A",
    },
    {
      "type": "pdf",
      "category": "Notes",
      "title": "Integration Formula Sheet",
      "subject": "Mathematics",
      "date": "08 Apr",
      "std": "12th Std - A",
    },
    {
      "type": "video",
      "category": "Notes",
      "title": "Organic Chemistry Basics",
      "subject": "Chemistry",
      "date": "05 Apr",
      "std": "11th Std",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: iceWhite,
      appBar: _buildAppBar(),
      floatingActionButton: _buildAddButton(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(),
          const SizedBox(height: 15),
          _buildCategoryQuickFilters(),
          const SizedBox(height: 10),
          Expanded(
            child: _resources.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.82,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                    itemCount: _resources.length,
                    itemBuilder: (context, index) =>
                        _buildModernResourceCard(_resources[index]),
                  ),
          ),
        ],
      ),
    );
  }

  // --- 🛠️ UPLOAD FORM ---
  void _showUploadSheet() {
    String tempType = "pdf";
    String tempSubject = _subjects.first;
    String tempBatch = _batches.first;
    String tempCategory = _categories.first;
    final TextEditingController titleController = TextEditingController();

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
                  "Upload Resource",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                const SizedBox(height: 25),

                Row(
                  children: [
                    Expanded(
                      child: _sheetDropdown(
                        "Select Batch",
                        tempBatch,
                        _batches,
                        (v) => setSheetState(() => tempBatch = v!),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: _sheetDropdown(
                        "Category",
                        tempCategory,
                        _categories,
                        (v) => setSheetState(() => tempCategory = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                TextField(
                  controller: titleController,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                  decoration: InputDecoration(
                    labelText: "Document Title",
                    labelStyle: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                    filled: true,
                    fillColor: iceWhite,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(
                      Icons.description_outlined,
                      color: accentBlue,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                _sheetDropdown(
                  "Select Subject",
                  tempSubject,
                  _subjects,
                  (v) => setSheetState(() => tempSubject = v!),
                ),
                const SizedBox(height: 25),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.attach_file_rounded),
                        label: const Text("FILE"),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          side: BorderSide(color: Colors.grey.shade300),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (titleController.text.isNotEmpty) {
                            setState(() {
                              _resources.insert(0, {
                                "type": tempType,
                                "category": tempCategory,
                                "title": titleController.text,
                                "subject": tempSubject,
                                "date": "Today",
                                "std": tempBatch,
                              });
                            });
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryNavy,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "PUBLISH",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildModernResourceCard(Map<String, dynamic> item) {
    bool isPdf = item['type'] == 'pdf';
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (isPdf ? Colors.red : Colors.blue).withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    isPdf
                        ? Icons.picture_as_pdf_rounded
                        : Icons.play_circle_fill,
                    color: isPdf ? Colors.red : Colors.blue,
                    size: 28,
                  ),
                ),
                const Spacer(),
                Text(
                  item['category'].toString().toUpperCase(),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    color: goldenAmber,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item['title'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                    fontSize: 13,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 10,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item['date'],
                      style: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: IconButton(
              icon: Icon(
                Icons.more_vert_rounded,
                size: 18,
                color: Colors.grey.shade400,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "CURRENT BATCH",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Colors.grey,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
            decoration: BoxDecoration(
              color: iceWhite,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedBatch,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: primaryNavy,
                ),
                items: _batches
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(
                          e,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedBatch = v!),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryQuickFilters() {
    final filters = ["All", "Notes", "Books", "Assignments"];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: filters.map((f) {
          bool isSelected = _activeCategory == f;
          return GestureDetector(
            onTap: () => setState(() => _activeCategory = f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? primaryNavy : Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: primaryNavy.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : [],
                border: Border.all(
                  color: isSelected ? primaryNavy : Colors.grey.shade200,
                ),
              ),
              child: Text(
                f,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey.shade600,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _sheetDropdown(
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
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: iceWhite,
            borderRadius: BorderRadius.circular(15),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 15),
            ),
            items: items
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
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
      "Study Vault",
      style: TextStyle(
        color: primaryNavy,
        fontWeight: FontWeight.w900,
        fontSize: 20,
        letterSpacing: -0.5,
      ),
    ),
  );

  Widget _buildAddButton() => FloatingActionButton(
    onPressed: _showUploadSheet,
    backgroundColor: primaryNavy,
    elevation: 10,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: Icon(Icons.add_rounded, color: goldenAmber, size: 40),
  );

  Widget _buildEmptyState() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.folder_open_rounded, size: 80, color: Colors.grey.shade300),
        const SizedBox(height: 15),
        Text(
          "No resources found",
          style: TextStyle(
            color: Colors.grey.shade400,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

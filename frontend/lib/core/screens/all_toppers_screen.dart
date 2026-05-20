import 'package:flutter/material.dart';

// 1. Data Model for a Topper (Year add kiya hai)
class TopperModel {
  final String name;
  final String percentage;
  final String imageUrl;
  final String gradeLevel;
  final String year; // ⚠️ NAYA FIELD: Topper kis saal ka hai

  TopperModel({
    required this.name,
    required this.percentage,
    required this.imageUrl,
    required this.gradeLevel,
    required this.year,
  });
}

// 2. Responsive Topper Card (Bina button ke, ekdum clean)
class TopperDirCard extends StatelessWidget {
  final TopperModel topper;

  const TopperDirCard({super.key, required this.topper});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Sab kuch center mein
          children: [
            // === Avatar ===
            CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage(topper.imageUrl),
              backgroundColor: Colors.grey.shade200,
            ),
            const SizedBox(height: 12),

            // === Name ===
            Text(
              topper.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),

            // === Percentage, Grade & Year ===
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(fontFamily: 'Poppins'),
                children: [
                  TextSpan(
                    text:
                        '${topper.percentage}\n', // Niche line mein shift karne ke liye \n
                    style: const TextStyle(
                      color: Color(0xFF22C55E), // Green color for score
                      fontSize: 16, // Thoda bada kiya percentage ko
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    // ⚠️ Yahan Grade ke sath Year bhi dikhega
                    text: '${topper.gradeLevel} • ${topper.year}',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 11,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Main Screen
class AllToppersScreen extends StatefulWidget {
  const AllToppersScreen({super.key});

  @override
  State<AllToppersScreen> createState() => _AllToppersScreenState();
}

class _AllToppersScreenState extends State<AllToppersScreen> {
  // Real-looking data with Years mixed in
  final List<TopperModel> _allToppers = [
    TopperModel(
      name: "Rahul Sharma",
      percentage: "98.5%",
      gradeLevel: "10th Grade",
      year: "2024",
      imageUrl: "https://i.pravatar.cc/150?img=11",
    ),
    TopperModel(
      name: "Priya Desai",
      percentage: "96.2%",
      gradeLevel: "12th Grade",
      year: "2023",
      imageUrl: "https://i.pravatar.cc/150?img=12",
    ),
    TopperModel(
      name: "Amit Patel",
      percentage: "95.8%",
      gradeLevel: "10th Grade",
      year: "2024",
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
    TopperModel(
      name: "Sneha Reddy",
      percentage: "97.1%",
      gradeLevel: "12th Grade",
      year: "2022",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
    TopperModel(
      name: "Rohan Gupta",
      percentage: "94.5%",
      gradeLevel: "9th Grade",
      year: "2024",
      imageUrl: "https://i.pravatar.cc/150?img=14",
    ),
    TopperModel(
      name: "Anjali Verma",
      percentage: "96.8%",
      gradeLevel: "11th Grade",
      year: "2023",
      imageUrl: "https://i.pravatar.cc/150?img=20",
    ),
    TopperModel(
      name: "Vikram Singh",
      percentage: "93.9%",
      gradeLevel: "9th Grade",
      year: "2022",
      imageUrl: "https://i.pravatar.cc/150?img=33",
    ),
    TopperModel(
      name: "Neha Kapoor",
      percentage: "95.4%",
      gradeLevel: "11th Grade",
      year: "2024",
      imageUrl: "https://i.pravatar.cc/150?img=41",
    ),
  ];

  List<TopperModel> _filteredToppers = [];
  final TextEditingController _searchController = TextEditingController();

  // ⚠️ Filters ke variables
  String _selectedGrade = "All";
  final List<String> _gradeOptions = [
    "All",
    "9th Grade",
    "10th Grade",
    "11th Grade",
    "12th Grade",
  ];

  String _selectedYear = "All";
  final List<String> _yearOptions = ["All", "2024", "2023", "2022"];

  @override
  void initState() {
    super.initState();
    _filteredToppers = _allToppers;
    _searchController.addListener(_filterData);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterData);
    _searchController.dispose();
    super.dispose();
  }

  // ⚠️ Updated Logic: Jo Search, Grade aur Year teeno ko ek sath filter karega
  void _filterData() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredToppers = _allToppers.where((topper) {
        final matchesSearch =
            topper.name.toLowerCase().contains(query) ||
            topper.percentage.contains(query);
        final matchesGrade =
            _selectedGrade == "All" || topper.gradeLevel == _selectedGrade;
        final matchesYear =
            _selectedYear == "All" || topper.year == _selectedYear;

        return matchesSearch && matchesGrade && matchesYear;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'Classes Toppers',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Container(
            height: 100,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFD54F), Color(0xFFFBFBFB)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Our Brightest Stars',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Meet the students who achieved excellence.',
                  style: TextStyle(color: Colors.grey.shade800, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Search Bar
            _buildSearchForm(),
            const SizedBox(height: 15),

            // 2. Grade Filter Row
            _buildFilterRow(_gradeOptions, _selectedGrade, (newValue) {
              setState(() => _selectedGrade = newValue);
              _filterData();
            }),
            const SizedBox(height: 10),

            // 3. Year Filter Row
            _buildFilterRow(_yearOptions, _selectedYear, (newValue) {
              setState(() => _selectedYear = newValue);
              _filterData();
            }),
            const SizedBox(height: 15),

            // 4. Grid View
            Expanded(
              child: _filteredToppers.isEmpty
                  ? Center(
                      child: Text(
                        "No toppers found for selected filters.",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  : GridView.builder(
                      itemCount: _filteredToppers.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        // ⚠️ MAGIC RATIO: Button hatane ke baad card ko square look diya hai
                        childAspectRatio: 0.90,
                      ),
                      itemBuilder: (context, index) {
                        // Button hta diya hai, sidha card return kar rahe hain
                        return TopperDirCard(topper: _filteredToppers[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchForm() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          hintText: "Search by name or percentage...",
          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15.0),
        ),
      ),
    );
  }

  // ⚠️ Ek hi function banaya jo Grade aur Year dono filters ke chips draw karega
  Widget _buildFilterRow(
    List<String> options,
    String selectedValue,
    ValueChanged<String> onSelected,
  ) {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          final isSelected = option == selectedValue;

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () => onSelected(option), // Click pe state change hogi
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFFFB300) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFFFB300)
                        : Colors.grey.shade300,
                  ),
                ),
                child: Center(
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

// ⚠️ NAYI TEACHER DETAILS SCREEN IMPORT KI HAI (Path check kar lena)
import 'package:frontend/core/screens/teacher_details_screen.dart';

// 1. Data Model for a Teacher
class TeacherModel {
  final String name;
  final String subject;
  final String imageUrl;
  final String gradeLevel;

  TeacherModel({
    required this.name,
    required this.subject,
    required this.imageUrl,
    required this.gradeLevel,
  });
}

// 2. Fully Responsive Teacher Directory Card
class TeacherDirCard extends StatelessWidget {
  final TeacherModel teacher;
  final VoidCallback onViewCourses;

  const TeacherDirCard({
    super.key,
    required this.teacher,
    required this.onViewCourses,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage(teacher.imageUrl),
              backgroundColor: Colors.grey.shade200,
            ),
            const SizedBox(height: 10),
            Text(
              teacher.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '${teacher.subject} • ${teacher.gradeLevel}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 35,
              child: ElevatedButton(
                onPressed: onViewCourses,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  padding: EdgeInsets.zero,
                ),
                child: const Text(
                  'Explore More', // ⚠️ BUTTON KA NAAM CHANGE KIYA HAI
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Main Screen
class AllTeachersScreen extends StatefulWidget {
  const AllTeachersScreen({super.key});

  @override
  State<AllTeachersScreen> createState() => _AllTeachersScreenState();
}

class _AllTeachersScreenState extends State<AllTeachersScreen> {
  // Real-looking data
  final List<TeacherModel> _allTeachers = [
    TeacherModel(
      name: "Dr. Albert Flores",
      subject: "Math",
      gradeLevel: "11th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=11",
    ),
    TeacherModel(
      name: "Prof. Darrell Steward",
      subject: "Biology",
      gradeLevel: "9th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=12",
    ),
    TeacherModel(
      name: "Dr. Jane Cooper",
      subject: "Physics",
      gradeLevel: "12th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=5",
    ),
    TeacherModel(
      name: "Mrs. Emily Chen",
      subject: "Chemistry",
      gradeLevel: "10th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=9",
    ),
    TeacherModel(
      name: "Mr. David Kim",
      subject: "History",
      gradeLevel: "9th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=14",
    ),
    TeacherModel(
      name: "Ms. Sophia Lee",
      subject: "English",
      gradeLevel: "10th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=20",
    ),
    TeacherModel(
      name: "Mr. Michael Brown",
      subject: "Comp Sci",
      gradeLevel: "11th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=33",
    ),
    TeacherModel(
      name: "Mrs. Maria Garcia",
      subject: "Math",
      gradeLevel: "12th Grade",
      imageUrl: "https://i.pravatar.cc/150?img=41",
    ),
  ];

  List<TeacherModel> _filteredTeachers = [];
  final TextEditingController _searchController = TextEditingController();

  String _selectedGrade = "All";
  final List<String> _gradeOptions = [
    "All",
    "9th Grade",
    "10th Grade",
    "11th Grade",
    "12th Grade",
  ];

  @override
  void initState() {
    super.initState();
    _filteredTeachers = _allTeachers;
    _searchController.addListener(_filterData);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterData);
    _searchController.dispose();
    super.dispose();
  }

  void _filterData() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredTeachers = _allTeachers.where((teacher) {
        final matchesSearch =
            teacher.name.toLowerCase().contains(query) ||
            teacher.subject.toLowerCase().contains(query);
        final matchesGrade =
            _selectedGrade == "All" || teacher.gradeLevel == _selectedGrade;

        return matchesSearch && matchesGrade;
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
          'Teachers\' Directory',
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
                  'Explore Our Expert Educators',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Connect with the right teacher to achieve your learning goals.',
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
            // Search Bar
            _buildSearchForm(),
            const SizedBox(height: 15),

            // Grade Filter
            _buildGradeFilter(),
            const SizedBox(height: 15),

            // Grid View
            Expanded(
              child: _filteredTeachers.isEmpty
                  ? Center(
                      child: Text(
                        "No teachers found for $_selectedGrade.",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  : GridView.builder(
                      itemCount: _filteredTeachers.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.72,
                          ),
                      itemBuilder: (context, index) {
                        return TeacherDirCard(
                          teacher: _filteredTeachers[index],
                          onViewCourses: () {
                            // ⚠️ YAHAN TEACHER DETAILS SCREEN SE LINK KIYA HAI
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TeacherDetailsScreen(
                                  name: _filteredTeachers[index].name,
                                  subject: _filteredTeachers[index].subject,
                                  imageUrl: _filteredTeachers[index].imageUrl,
                                ),
                              ),
                            );
                          },
                        );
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
          hintText: "Search by name, subject...",
          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15.0),
        ),
      ),
    );
  }

  Widget _buildGradeFilter() {
    return SizedBox(
      height: 35, // Filter chips ki height
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _gradeOptions.length,
        itemBuilder: (context, index) {
          final grade = _gradeOptions[index];
          final isSelected = grade == _selectedGrade;

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedGrade = grade;
                });
                _filterData();
              },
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
                    grade,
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

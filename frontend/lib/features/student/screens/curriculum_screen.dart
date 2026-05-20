import 'package:flutter/material.dart';

// 1. Data Models
class Chapter {
  final String name;
  final bool isCompleted;

  Chapter({required this.name, required this.isCompleted});
}

class SubjectProgress {
  final String subject;
  final String teacher;
  final double progress; // 0.0 to 1.0
  final List<Chapter> chapters;
  final Color color;

  SubjectProgress({
    required this.subject,
    required this.teacher,
    required this.progress,
    required this.chapters,
    required this.color,
  });
}

// 2. Main Screen
class CurriculumScreen extends StatefulWidget {
  const CurriculumScreen({super.key});

  @override
  State<CurriculumScreen> createState() => _CurriculumScreenState();
}

class _CurriculumScreenState extends State<CurriculumScreen> {
  // Dummy Data
  final List<SubjectProgress> _curriculumData = [
    SubjectProgress(
      subject: "Mathematics",
      teacher: "Dr. Albert Flores",
      progress: 0.75, // 75% Done
      color: const Color(0xFFFFB300), // Theme Color
      chapters: [
        Chapter(name: "Trigonometry", isCompleted: true),
        Chapter(name: "Algebra Basics", isCompleted: true),
        Chapter(name: "Calculus I", isCompleted: true),
        Chapter(name: "Probability", isCompleted: false),
      ],
    ),
    SubjectProgress(
      subject: "Physics",
      teacher: "Dr. Jane Cooper",
      progress: 0.33, // 33% Done
      color: const Color(0xFF4DD0E1),
      chapters: [
        Chapter(name: "Thermodynamics", isCompleted: true),
        Chapter(name: "Optics", isCompleted: false),
        Chapter(name: "Electromagnetism", isCompleted: false),
      ],
    ),
    SubjectProgress(
      subject: "Chemistry",
      teacher: "Mrs. Emily Chen",
      progress: 1.0, // 100% Done
      color: const Color(0xFF81C784),
      chapters: [
        Chapter(name: "Organic Chemistry", isCompleted: true),
        Chapter(name: "Periodic Table", isCompleted: true),
        Chapter(name: "Atomic Structure", isCompleted: true),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBFB),
        elevation: 0,
        title: const Text(
          'Curriculum Tracker',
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
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === 1. GAMIFIED TOP DASHBOARD ===
            _buildHeroProgressCard(),

            // === 2. SUBJECT LIST HEADER ===
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10,
              ),
              child: Text(
                "My Subjects",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ),

            // === 3. SUBJECT CARDS WITH TIMELINE ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: _curriculumData
                    .map((data) => _buildSmartSubjectCard(data))
                    .toList(),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildHeroProgressCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD54F), Color(0xFFFFB300)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFB300).withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular Progress
          SizedBox(
            height: 90,
            width: 90,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: 0.68, // Overall Progress
                  strokeWidth: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                const Center(
                  child: Text(
                    "68%",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 25),
          // Motivational Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Great Going, Sahil! 🚀",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "You've mastered 12 out of 18 chapters across all subjects.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black87.withValues(alpha: 0.8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmartSubjectCard(SubjectProgress data) {
    // ⚠️ SMART LOGIC: Find the next pending chapter
    final pendingChapters = data.chapters.where((c) => !c.isCompleted);
    final nextChapterName = pendingChapters.isNotEmpty
        ? pendingChapters.first.name
        : "All Completed 🎉";
    final isFullyDone = data.progress == 1.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          childrenPadding: const EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: 20,
          ),

          // Icon on the left
          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFullyDone
                  ? const Color(0xFF81C784).withValues(alpha: 0.15)
                  : data.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isFullyDone ? Icons.task_alt : Icons.menu_book_rounded,
              color: isFullyDone ? const Color(0xFF81C784) : data.color,
              size: 24,
            ),
          ),

          // Title & "Up Next"
          title: Text(
            data.subject,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Highlight 'Up Next' chapter
                Row(
                  children: [
                    Icon(
                      isFullyDone ? Icons.celebration : Icons.play_circle_fill,
                      size: 14,
                      color: isFullyDone ? Colors.green : Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        isFullyDone
                            ? "All Chapters Done!"
                            : "Next: $nextChapterName",
                        style: TextStyle(
                          color: isFullyDone
                              ? Colors.green.shade700
                              : Colors.grey.shade700,
                          fontSize: 12,
                          fontWeight: isFullyDone
                              ? FontWeight.bold
                              : FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Modern Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: data.progress,
                    minHeight: 5,
                    backgroundColor: Colors.grey.shade100,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isFullyDone ? const Color(0xFF81C784) : data.color,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Percentage on the right
          trailing: Text(
            "${(data.progress * 100).toInt()}%",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isFullyDone ? const Color(0xFF81C784) : data.color,
            ),
          ),

          // === THE TIMELINE EXPANDED VIEW ===
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Divider(),
            ),
            // Header for Chapters
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Syllabus Breakdown",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.grey.shade800,
                  ),
                ),
                Text(
                  data.teacher,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Timeline List
            ...List.generate(data.chapters.length, (index) {
              final chapter = data.chapters[index];
              final isLast = index == data.chapters.length - 1;

              return _buildTimelineChapter(chapter, isLast, data.color);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineChapter(Chapter chapter, bool isLast, Color themeColor) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline Line & Dot
          SizedBox(
            width: 30,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Line
                if (!isLast)
                  Positioned(
                    top: 15,
                    bottom: -15, // Connects to next item
                    child: Container(
                      width: 2,
                      color: chapter.isCompleted
                          ? const Color(0xFF81C784)
                          : Colors.grey.shade200,
                    ),
                  ),
                // Dot / Icon
                Positioned(
                  top: 5,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      chapter.isCompleted
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: chapter.isCompleted
                          ? const Color(0xFF81C784)
                          : Colors.grey.shade300,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Chapter Text
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6), // Align with dot
                  Text(
                    chapter.name,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: chapter.isCompleted
                          ? FontWeight.normal
                          : FontWeight.w600,
                      color: chapter.isCompleted
                          ? Colors.grey.shade600
                          : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Status Badge (Done/Pending)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: chapter.isCompleted
                    ? Colors.green.shade50
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                chapter.isCompleted ? "Done" : "Pending",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: chapter.isCompleted
                      ? Colors.green.shade700
                      : Colors.grey.shade500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

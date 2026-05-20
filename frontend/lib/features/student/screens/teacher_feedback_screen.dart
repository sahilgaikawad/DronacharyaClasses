import 'package:flutter/material.dart';

class TeacherFeedbackScreen extends StatefulWidget {
  final String teacherName;
  final String subject;
  final String imageUrl;

  const TeacherFeedbackScreen({
    super.key,
    this.teacherName = "Dr. Albert Flores",
    this.subject = "Mathematics",
    this.imageUrl = "https://i.pravatar.cc/150?img=11",
  });

  @override
  State<TeacherFeedbackScreen> createState() => _TeacherFeedbackScreenState();
}

class _TeacherFeedbackScreenState extends State<TeacherFeedbackScreen> {
  int _currentRating = 0;
  final TextEditingController _commentController = TextEditingController();

  // Quick Feedback Tags
  final List<String> _feedbackTags = [
    "Great Explanations 🎯",
    "Interactive Class 🤝",
    "Clear Doubts 💡",
    "A bit fast 🏃‍♂️",
    "Needs more examples 📚",
    "Friendly Nature 😊",
  ];

  final Set<String> _selectedTags = {};

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitFeedback() {
    if (_currentRating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please give a star rating first!"),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Yahan API call hoga feedback submit karne ka
    FocusScope.of(context).unfocus();

    // Success State
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 50,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Thank You!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your feedback helps us improve.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Close feedback screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF111827),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minimumSize: const Size(double.infinity, 45),
                ),
                child: const Text(
                  "Done",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // ⚠️ GESTURE DETECTOR: Screen par kahin bhi tap karne se keyboard band hoga
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              // === 1. HEADER & TEACHER INFO ===
              const Text(
                "Rate your Experience",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "How was your learning experience with",
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 25),

              // Teacher Avatar
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFFB300),
                    width: 2,
                  ), // Amber border
                ),
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(widget.imageUrl),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                widget.teacherName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  widget.subject,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // === 2. INTERACTIVE STAR RATING ===
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentRating = index + 1;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: Icon(
                        index < _currentRating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 45,
                        color: index < _currentRating
                            ? const Color(0xFFFFB300)
                            : Colors.grey.shade300,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 15),
              Text(
                _getRatingText(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _currentRating > 0
                      ? const Color(0xFFFFB300)
                      : Colors.transparent,
                ),
              ),

              const SizedBox(height: 35),

              // === 3. QUICK FEEDBACK TAGS ===
              // Only show tags if rating is given to keep UI clean initially
              if (_currentRating > 0) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "What stood out?",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _feedbackTags.map((tag) {
                    final isSelected = _selectedTags.contains(tag);
                    return ChoiceChip(
                      label: Text(tag),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedTags.add(tag);
                          } else {
                            _selectedTags.remove(tag);
                          }
                        });
                      },
                      backgroundColor: Colors.white,
                      selectedColor: const Color(0xFFFFF8E1), // Light Amber
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.orange.shade800
                            : Colors.grey.shade700,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFFFFB300)
                              : Colors.grey.shade300,
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                // === 4. DETAILED COMMENT BOX ===
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Any other suggestions? (Optional)",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: TextField(
                    controller: _commentController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: "Write your feedback here...",
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(15),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // === 5. SUBMIT BUTTON ===
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _submitFeedback,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF111827,
                      ), // Dark Theme Button
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Submit Feedback",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Helper method for dynamic rating text
  String _getRatingText() {
    switch (_currentRating) {
      case 1:
        return "Needs Improvement 😕";
      case 2:
        return "Below Average 😐";
      case 3:
        return "Good 😌";
      case 4:
        return "Very Good! 😃";
      case 5:
        return "Excellent! 🤩";
      default:
        return "";
    }
  }
}

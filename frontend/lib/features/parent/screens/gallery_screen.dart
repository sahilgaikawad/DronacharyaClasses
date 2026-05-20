import 'package:flutter/material.dart';

// 1. Data Model
class GalleryItem {
  final String id;
  final String imageUrl;
  final String title;
  final String date;
  final String category;

  GalleryItem({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.date,
    required this.category,
  });
}

// 2. Main Screen
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  // Categories
  final List<String> _categories = [
    "All",
    "Events",
    "Classroom",
    "Achievements",
    "Trips",
  ];
  String _selectedCategory = "All";

  // Dummy Data
  final List<GalleryItem> _galleryItems = [
    GalleryItem(
      id: "1",
      imageUrl:
          "https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=600&q=80",
      title: "Science Exhibition",
      date: "12 Oct 2023",
      category: "Events",
    ),
    GalleryItem(
      id: "2",
      imageUrl:
          "https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=600&q=80",
      title: "Interactive Class",
      date: "05 Oct 2023",
      category: "Classroom",
    ),
    GalleryItem(
      id: "3",
      imageUrl:
          "https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=600&q=80",
      title: "Math Olympiad Winners",
      date: "28 Sep 2023",
      category: "Achievements",
    ),
    GalleryItem(
      id: "4",
      imageUrl:
          "https://images.unsplash.com/photo-1511632765486-a01980e01a18?auto=format&fit=crop&w=600&q=80",
      title: "Annual Day Dance",
      date: "15 Sep 2023",
      category: "Events",
    ),
    GalleryItem(
      id: "5",
      imageUrl:
          "https://images.unsplash.com/photo-1531366935534-11884c715eb3?auto=format&fit=crop&w=600&q=80",
      title: "Lonavala Trip",
      date: "01 Sep 2023",
      category: "Trips",
    ),
    GalleryItem(
      id: "6",
      imageUrl:
          "https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?auto=format&fit=crop&w=600&q=80",
      title: "Physics Lab",
      date: "20 Aug 2023",
      category: "Classroom",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter Logic
    List<GalleryItem> filteredItems = _selectedCategory == "All"
        ? _galleryItems
        : _galleryItems
              .where((item) => item.category == _selectedCategory)
              .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Gallery",
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black87,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === 1. TOP HEADER ===
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Memories & Highlights",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Glimpses of Sahil's institute activities.",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          ),

          // === 2. CATEGORY FILTERS ===
          _buildCategoryFilters(),
          const SizedBox(height: 10),

          // === 3. IMAGE GRID ===
          Expanded(
            child: filteredItems.isEmpty
                ? Center(
                    child: Text(
                      "No photos found for $_selectedCategory",
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // 2 columns
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.85, // Slightly taller than wide
                        ),
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      return _buildImageCard(filteredItems[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildCategoryFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: _categories.map((category) {
          bool isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedCategory = category);
                }
              },
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF111827), // Dark active background
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected
                      ? const Color(0xFF111827)
                      : Colors.grey.shade300,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildImageCard(GalleryItem item) {
    return GestureDetector(
      onTap: () {
        // Full Screen Image Viewer Navigation
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FullScreenImage(item: item)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ⚠️ HERO WIDGET: For smooth full-screen animation
              Hero(
                tag: item.id,
                child: Image.network(
                  item.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
              // Gradient Overlay at bottom for text readability
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.date,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- FULL SCREEN IMAGE VIEWER WIDGET ---
class FullScreenImage extends StatelessWidget {
  final GalleryItem item;

  const FullScreenImage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              item.date,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Center(
        // InteractiveViewer allows pinch-to-zoom!
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 1.0,
          maxScale: 4.0,
          child: Hero(
            tag: item.id,
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),
    );
  }
}

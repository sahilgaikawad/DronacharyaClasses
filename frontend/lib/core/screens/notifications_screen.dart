import 'package:flutter/material.dart';

// 1. Data Model: API se data aane par isme save hoga
class NotificationModel {
  final Widget iconWidget;
  final String message;
  final String time;
  final bool isUnread;

  NotificationModel({
    required this.iconWidget,
    required this.message,
    required this.time,
    required this.isUnread,
  });
}

// 2. Common UI Screen
class NotificationsScreen extends StatefulWidget {
  // Kal ko hum yahan 'userRole' bhi pass kar sakte hain taaki us hisab se API call ho
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool isUnreadSelected = true;

  // Dummy Data (Baad mein ye Database se aayega)
  final List<NotificationModel> allNotifications = [
    NotificationModel(
      iconWidget: const CircleAvatar(
        radius: 20,
        backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
      ),
      message: "Robert Fox is coming to your selected place for the session",
      time: "6h ago",
      isUnread: true,
    ),
    NotificationModel(
      iconWidget: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.grey.shade200,
        child: const Icon(Icons.calendar_today, color: Colors.grey, size: 20),
      ),
      message:
          "Your live session with Robert Fox starts in 30 minutes. Get ready!",
      time: "Monday 12:18am",
      isUnread: true,
    ),
    NotificationModel(
      iconWidget: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.red.shade100,
        child: const Icon(Icons.close, color: Colors.red, size: 20),
      ),
      message:
          "Your session with Robert Fox on 01 Jul, 12:00- 1:00 has been cancelled",
      time: "1w ago",
      isUnread: false,
    ),
    NotificationModel(
      iconWidget: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.green.shade100,
        child: const Icon(Icons.check, color: Colors.green, size: 20),
      ),
      message:
          "You have successfully purchased the course Problem solving strategies Start learning now",
      time: "19d ago",
      isUnread: false,
    ),
    NotificationModel(
      iconWidget: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.purple.shade100,
        child: const Icon(
          Icons.local_offer_outlined,
          color: Colors.purple,
          size: 20,
        ),
      ),
      message:
          "Special Offer! Get 20% off on Problem solving strategies Limited time only!",
      time: "1m ago",
      isUnread: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Tab ke hisaab se filter lagana
    List<NotificationModel> displayList = isUnreadSelected
        ? allNotifications.where((n) => n.isUnread).toList()
        : allNotifications;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            fontFamily: 'Poppins',
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              // Yahan DB update call hoga "Mark all read" karne ke liye
              setState(() {
                // Dummy logic to clear unread locally
                allNotifications.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("All marked as read")),
              );
            },
            icon: const Icon(Icons.check, color: Color(0xFFFFB300), size: 18),
            label: const Text(
              "Mark all as read",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(color: Colors.black12, height: 1),

          // === 1. TABS ===
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 15.0,
            ),
            child: Row(
              children: [
                _buildTab(
                  "Unread",
                  isUnreadSelected,
                  () => setState(() => isUnreadSelected = true),
                ),
                const SizedBox(width: 10),
                _buildTab(
                  "All",
                  !isUnreadSelected,
                  () => setState(() => isUnreadSelected = false),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.black12, height: 1),

          // === 2. LIST VIEW ===
          Expanded(
            child: displayList.isEmpty
                ? Center(
                    child: Text(
                      isUnreadSelected
                          ? "No unread notifications!"
                          : "No notifications yet!",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemCount: displayList.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationItem(displayList[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Chota function Tabs ke liye
  Widget _buildTab(String text, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFB300) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // Chota function har List Item ke liye
  Widget _buildNotificationItem(NotificationModel item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          item.iconWidget,
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.message,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    fontWeight: item.isUnread
                        ? FontWeight.w600
                        : FontWeight.normal,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item.time,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

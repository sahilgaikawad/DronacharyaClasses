import 'package:flutter/material.dart';

class InstituteReportsScreen extends StatefulWidget {
  const InstituteReportsScreen({super.key});

  @override
  State<InstituteReportsScreen> createState() => _InstituteReportsScreenState();
}

class _InstituteReportsScreenState extends State<InstituteReportsScreen> {
  // --- THEME COLORS ---
  final Color primaryNavy = const Color(0xFF0F172A);
  final Color goldenAmber = const Color(0xFFFFB300);
  final Color iceWhite = const Color(0xFFF8FAFC);
  final Color successGreen = const Color(0xFF10B981);
  final Color errorRed = const Color(0xFFEF4444);

  // --- DUMMY DATA FOR ANALYTICS ---
  final double totalFeesCollected = 450000;
  final double totalExpenses = 120000;

  final List<Map<String, dynamic>> stdWiseData = [
    {"std": "12th", "collected": 180000, "pending": 20000, "students": 45},
    {"std": "11th", "collected": 120000, "pending": 35000, "students": 52},
    {"std": "10th", "collected": 95000, "pending": 15000, "students": 38},
    {"std": "9th", "collected": 55000, "pending": 10000, "students": 30},
  ];

  @override
  Widget build(BuildContext context) {
    double netProfit = totalFeesCollected - totalExpenses;

    return Scaffold(
      backgroundColor: iceWhite,
      appBar: AppBar(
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
          "Financial Reports",
          style: TextStyle(
            color: primaryNavy,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.download_for_offline_rounded, color: primaryNavy),
            onPressed: () {
              // PDF Export Logic
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. MAIN FINANCIAL SUMMARY CARD
            _buildMainProfitCard(netProfit),

            const SizedBox(height: 30),
            _sectionLabel("REVENUE BY STANDARD"),
            const SizedBox(height: 15),

            // 2. STD WISE REVENUE LIST
            ...stdWiseData.map((data) => _buildStdRevenueTile(data)),

            const SizedBox(height: 30),
            _sectionLabel("EXPENSE SNAPSHOT"),
            const SizedBox(height: 15),

            // 3. EXPENSE VS INCOME MINI CARD
            _buildExpenseVsIncomeChart(),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildMainProfitCard(double profit) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: primaryNavy.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "TOTAL NET PROFIT",
            style: TextStyle(
              color: Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₹${profit.toStringAsFixed(0)}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _moneyStat(
                "Income",
                "₹${totalFeesCollected.toStringAsFixed(0)}",
                successGreen,
              ),
              Container(width: 1, height: 30, color: Colors.white12),
              _moneyStat(
                "Expenses",
                "₹${totalExpenses.toStringAsFixed(0)}",
                errorRed,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _moneyStat(String label, String amount, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          amount,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _buildStdRevenueTile(Map<String, dynamic> data) {
    double total = data['collected'] + data['pending'];
    double progress = data['collected'] / total;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: goldenAmber.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      data['std'],
                      style: TextStyle(
                        color: goldenAmber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Collected: ₹${data['collected']}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryNavy,
                        ),
                      ),
                      Text(
                        "${data['students']} Students Registered",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                "₹${data['pending']} Pending",
                style: TextStyle(
                  color: errorRed,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: iceWhite,
              color: successGreen,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseVsIncomeChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          _expenseRow("Teacher Salaries", "₹80,000", 0.6),
          const SizedBox(height: 15),
          _expenseRow("Rent & Electricity", "₹25,000", 0.2),
          const SizedBox(height: 15),
          _expenseRow("Stationary & Marketing", "₹15,000", 0.2),
        ],
      ),
    );
  }

  Widget _expenseRow(String title, String amount, double ratio) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: primaryNavy.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            Text(
              amount,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: ratio,
          backgroundColor: iceWhite,
          color: primaryNavy.withValues(alpha: 0.2),
          minHeight: 4,
        ),
      ],
    );
  }

  Widget _sectionLabel(String t) => Padding(
    padding: const EdgeInsets.only(left: 5),
    child: Text(
      t,
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w900,
        color: Colors.grey.shade500,
        letterSpacing: 1.5,
      ),
    ),
  );
}

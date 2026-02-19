import 'package:flutter/material.dart';
import 'calendar_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Monday",
                style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text("25 October",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ],
        ),
       actions: [
  IconButton(
    onPressed: () {}, 
    icon: const Icon(Icons.search, color: Colors.black),
  ),
  Padding(
    padding: const EdgeInsets.only(right: 16),
    child: CircleAvatar(
      radius: 18,
      backgroundImage: const AssetImage("lib/images/profile.png"),
    ),
  ),
],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hi Surf.",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "5 tasks are pending",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Container(
  height: 110,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: const Color(0xFF6C63FF),
    borderRadius: BorderRadius.circular(24),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Information Architecture",
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 4),
      const Text(
        "Saber & Oro",
        style: TextStyle(color: Colors.white70, fontSize: 12),
      ),
      const Spacer(),
      Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundImage: AssetImage("lib/images/saber.jpg"),
          ),
          const SizedBox(width: 6),
          CircleAvatar(
            radius: 12,
            backgroundImage: AssetImage("lib/images/oro.png"),
          ),
          const Spacer(),
          const Text("Now", style: TextStyle(color: Colors.white)),
        ],
      ),
    ],
  ),
),
            const SizedBox(height: 24),

            const Text(
              "Monthly Preview",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // left column
    Column(
      children: [
        StatCard(
          width: 162,
          height: 150,
          number: "22",
          label: "Done",
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFA9FFEA), Color(0xFF00B388)],
          ),
        ),
        const SizedBox(height: 26),
        StatCard(
          width: 162,
          height: 105,
          number: "12",
          label: "Ongoing",
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFA0BC), Color(0xFFFF1B5E)],
          ),
        ),
      ],
    ),

    const SizedBox(width: 20),

    // right column
    Column(
      children: [
        StatCard(
          width: 161,
          height: 105,
          number: "7",
          label: "In Progress",
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFD29D), Color(0xFFFF9E2D)],
          ),
        ),
        const SizedBox(height: 26),
        StatCard(
          width: 161,
          height: 149,
          number: "14",
          label: "Waiting For Review",
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFB1EEFF), Color(0xFF29BAE2)],
          ),
        ),
      ],
    ),
  ],
),
          ],
        ),
      ),

      // Bottom navigation (მარტო სახლი და კალენდრი მუშაობს)
      bottomNavigationBar: Stack(
  clipBehavior: Clip.none,
  children: [
    // Navigation Bar
    Container(
      height: 90,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6C63FF),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const CalendarScreen(),
              ),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "lib/images/Home.png",
              width: 24,
              height: 24,
              color: const Color(0xFF6C63FF),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "lib/images/Calendar.png",
              width: 18,
              height: 20,
              color: const Color(0xFFD4E1F5),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "lib/images/Chat.png",
              width: 20,
              height: 20,
              color: const Color(0xFFD4E1F5),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "lib/images/Profile_icon.png",
              width: 16,
              height: 20,
              color:  const Color(0xFFD4E1F5),
            ),
            label: "",
          ),
        ],
      ),
    ),

    Positioned(
      bottom: 0,
      left: 16, 
      child: Image.asset(
        "lib/images/Vector 1.png",
        width: 71,
        height: 21,
        fit: BoxFit.contain,
      ),
    ),
  ],
),
    );
  }
}
class StatCard extends StatelessWidget {
  final double width;
  final double height;
  final String number;
  final String label;
  final Gradient gradient;

  const StatCard({
    super.key,
    required this.width,
    required this.height,
    required this.number,
    required this.label,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        number,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 6),
      Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.white,
        ),
      ),
    ],
  ),
),
    );
  }
}
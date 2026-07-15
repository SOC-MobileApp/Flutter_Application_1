import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/stat_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
  "Hi Surf.",
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).textTheme.bodyLarge?.color,
  ),
),
            const SizedBox(height: 4),
             Text(
              "5 tasks are pending",
              style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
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

             Text(
              "Monthly Preview",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, 
              color: Theme.of(context).textTheme.bodyLarge?.color),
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
      );
  }
}
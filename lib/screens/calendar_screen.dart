import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "April",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      actions: [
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
            // Dates
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _DateCircle("4", "Sat", false),
                _DateCircle("5", "Sun", true),
                _DateCircle("6", "Mon", false),
                _DateCircle("7", "Tue", false),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              "Ongoing",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            _TaskTile(
              time: "9:00 AM - 10:00 AM",
              title: "Information Architecture",
              color: Colors.orange,
            ),
            _TaskTile(
              time: "11:00 AM - 12:00 PM",
              title: "Software Testing",
              color: Colors.blue,
            ),
            _TaskTile(
              time: "1:00 PM - 2:00 PM",
              title: "Mobile App Design",
              color: Colors.red,
            ),
          ],
        ),
        
      ),
    );
  }
}
class _DateCircle extends StatelessWidget {
  final String day;
  final String name;
  final bool selected;
  const _DateCircle(this.day, this.name, this.selected);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: selected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(day,
              style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold)),
          Text(name,
              style: TextStyle(
                  color: selected ? Colors.white : Colors.grey,
                  fontSize: 12)),
        ],
      ),
    );
  }
}
class _TaskTile extends StatelessWidget {
  final String time;
  final String title;
  final Color color;
  const _TaskTile({
    required this.time,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(time,
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
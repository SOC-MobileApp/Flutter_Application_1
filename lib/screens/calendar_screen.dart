import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white,      
      body: Padding(
        padding: const EdgeInsets.all(16),
       child: SingleChildScrollView(
  child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// header
Row(
  children: [
    IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.black),
      onPressed: () => Navigator.pop(context),
    ),
    const Spacer(),
    const CircleAvatar(
      radius: 18,
      backgroundImage: AssetImage("lib/images/profile.png"),
    ),
  ],
),

const SizedBox(height: 12),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text(
      '← Mar',
      style: TextStyle(
        fontSize: 16, // bigger
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    ),
    Text(
      'April',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),
    Text(
      'May →',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    ),
  ],
),

const SizedBox(height: 24),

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

           Stack(
  children: [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
   Column(
  children: const [
    Text("9AM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 55),
    Text("10AM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 20), // space for dot + line
    Text("10AM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 20),
    Text("11AM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 55),
    Text("12PM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 50),
    Text("1PM", style: TextStyle(color: Colors.grey)),
    SizedBox(height: 55),
    Text("2PM", style: TextStyle(color: Colors.grey)),
  ],
),
    const SizedBox(width: 16),
    Expanded(
      child: Column(
        children: const [
          _TaskTile(
  title: "Information Architecture",
  names: "Saber & Oro",
  time: "9:00 AM - 10:00 AM",
  color: Color(0xFFFF9E2D),
  avatars: [
    "lib/images/saber.jpg",
    "lib/images/oro.png",
  ],
),
_TaskTile(
  title: "Software Testing",
  names: "Saber & Mike",
  time: "11:00 AM - 12:00 PM",
  color: Color(0xFF29BAE2),
  avatars: [
    "lib/images/saber.jpg",
    "lib/images/mike.jpg",
  ],
),
_TaskTile(
  title: "Mobile App Design",
  names: "Mike & Oro",
  time: "1:00 PM - 2:00 PM",
  color: Color(0xFFFF1B5E),
  avatars: [
    "lib/images/mike.jpg",
    "lib/images/oro.png",
  ],
),
        ],
      ),
    ),
  ],
),
Positioned(
  top: 124, 
  left: 56,
  child: Container(
    width: 10,
    height: 10,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFF8B78FF), Color(0xFF5451D6)],
      ),
    ),
  ),
),
Positioned(
  top: 128,
  left: 72,
  child: Container(
    width: 260,
    height: 2,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF8B78FF), Color(0xFF5451D6)],
      ),
    ),
  ),
),
      ],
    ),
          ],
        ),
       ),
      ), 
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: 1, // calendar selected
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6C63FF),
          unselectedItemColor: Colors.grey,
          onTap: (index) {
            if (index == 0) {
              Navigator.pop(context); // go back to home
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "",
            ),
            BottomNavigationBarItem(
  icon: Column(
    children: [
      Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color(0xFF8B78FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(Icons.calendar_today, color: Colors.white),
      ),     
    ],
  ),
  label: "",
),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "",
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
  width: 70,
height: 120,
decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(43),
  gradient: selected
      ? const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF8B78FF),
            Color(0xFF5451D6),
          ],
        )
      : null,
  color: selected ? null : Colors.white,
  boxShadow: selected
      ? []
      : const [
          BoxShadow(
            color: Color(0x1A8D8D8D),
            blurRadius: 25,
            offset: Offset(0, 4),
          ),
        ],
),
      child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
          Text(
  day,
  style: TextStyle(
    fontSize: 24, 
    fontWeight: FontWeight.w700,
    color: selected ? Colors.white : Colors.black,
  ),
),
const SizedBox(height: 10),
Text(
  name,
  style: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: selected ? Colors.white : Colors.black,
  ),
),
        ],
      ),
    );
  }
}
class _TaskTile extends StatelessWidget {
  final String time;
  final String title;
  final String names;
  final Color color;
  final List<String> avatars;

  const _TaskTile({
    required this.time,
    required this.title,
     required this.names,
    required this.color,
    required this.avatars,
  });
  List<Color> get gradientColors {
  if (color == const Color(0xFFFF9E2D)) {
    return const [Color(0xFFFFD29D), Color(0xFFFF9E2D)];
  }
  if (color == const Color(0xFF29BAE2)) {
    return const [Color(0xFFB1EEFF), Color(0xFF29BAE2)];
  }
  return const [Color(0xFFFFA0BC), Color(0xFFFF1B5E)];
}

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 35),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(15),
  gradient: LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: gradientColors,
),
),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text(
  title,
  style: const TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 14,
  ),
),

const SizedBox(height: 4),

Text(
  names,
  style: const TextStyle(
    color: Colors.white70,
    fontSize: 12,
  ),
),

const SizedBox(height: 12),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Row(
  children: avatars
      .map(
        (img) => Padding(
          padding: const EdgeInsets.only(right: 0),
          child: CircleAvatar(
            radius: 10,
            backgroundImage: AssetImage(img),
          ),
        ),
      )
      .toList(),
),
    Text(
      time,
      style: const TextStyle(color: Colors.white, fontSize: 12),
    ),
  ],
), 
        ],
      ),
    );
  }
}
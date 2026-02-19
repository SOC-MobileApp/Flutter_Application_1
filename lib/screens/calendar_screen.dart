import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'home_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}
class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime now;
  late DateTime selectedDate;
  late DateTime currentMonthDate;
final ScrollController _scrollController = ScrollController();
Widget _hourItem(DateTime time) {
  return SizedBox(
    height: hourHeight,
    child: Align(
      alignment: Alignment.topLeft,
      child: Text(
        DateFormat.j().format(time),
        style: const TextStyle(color: Colors.grey),
      ),
    ),
  );
}

@override
void initState() {
  super.initState();
  now = DateTime.now();
  selectedDate = now;
  currentMonthDate = DateTime(now.year, now.month);
}
static const int startHourConst = 9;
static const int endHourConst = 18;
static const double hourHeight = 80;

final Map<int, List<Map<String, dynamic>>> tasksByDay = {
  -1: [
    {
      "title": "Frontend Planning",
      "names": "Saber & Mike",
      "time": "9:00 AM - 10:00 AM",
      "color": Color(0xFF29BAE2),
      "avatars": [
        "lib/images/saber.jpg",
        "lib/images/mike.jpg",
      ],
    },
  ],
  0: [
    {
      "title": "Information Architecture",
      "names": "Saber & Oro",
      "time": "9:00 AM - 10:00 AM",
      "color": Color(0xFFFF9E2D),
      "avatars": [
        "lib/images/saber.jpg",
        "lib/images/oro.png",
      ],
    },
    {
      "title": "Software Testing",
      "names": "Saber & Mike",
      "time": "11:00 AM - 12:00 PM",
      "color": Color(0xFF29BAE2),
      "avatars": [
        "lib/images/saber.jpg",
        "lib/images/mike.jpg",
      ],
    },
    {
      "title": "Mobile App Design",
      "names": "Mike & Oro",
      "time": "1:00 PM - 2:00 PM",
      "color": Color(0xFFFF1B5E),
      "avatars": [
        "lib/images/mike.jpg",
        "lib/images/oro.png",
      ],
    },
  ],
  1: [
    {
      "title": "Client Meeting",
      "names": "Oro & Mike",
      "time": "9:00 AM - 10:00 AM",
      "color": Color(0xFFFF1B5E),
      "avatars": [
        "lib/images/oro.png",
        "lib/images/mike.jpg",
      ],
    },
  ],
};

@override
  Widget build(BuildContext context) {
    final DateTime monthBase = currentMonthDate;
final String currentMonth =
    DateFormat('MMMM').format(monthBase);
List<Widget> _buildTasksForSelectedDay() {
  final int dayOffset =
      selectedDate.difference(DateTime(now.year, now.month, now.day)).inDays;

  final tasks = tasksByDay[dayOffset] ?? [];

  return tasks.map((task) {
   final startTimeString = task["time"].split(" - ")[0]; 

int startHour = int.parse(startTimeString.split(":")[0]);

if (startTimeString.contains("PM") && startHour != 12) {
  startHour += 12;
}

double top = (startHour - startHourConst) * hourHeight;

if (startHour > 10) {
  top += hourHeight;
}
    return Positioned(
      top: top,
      left: 70,
      right: 16,
      child: _TaskTile(
        title: task["title"],
        names: task["names"],
        time: task["time"],
        color: task["color"],
        avatars: List<String>.from(task["avatars"]),
      ),
    );
  }).toList();
}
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
  children: [
    GestureDetector(
      onTap: () {
        setState(() {
          currentMonthDate =
              DateTime(currentMonthDate.year, currentMonthDate.month - 1);
        });
      },
      child: Row(
        children: [
          const Icon(Icons.arrow_back_ios, size: 16),
          const SizedBox(width: 4),
          Text(
            DateFormat.MMM().format(
              DateTime(currentMonthDate.year, currentMonthDate.month - 1),
            ),
          ),
        ],
      ),
    ),
    Text(
      currentMonth,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    GestureDetector(
      onTap: () {
        setState(() {
          currentMonthDate = DateTime(currentMonthDate.year, currentMonthDate.month + 1);
        });
      },
      child: Row(
        children: [
          Text(
            DateFormat.MMM().format(
              DateTime(currentMonthDate.year, currentMonthDate.month + 1),
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    ),
  ],
),

const SizedBox(height: 24),

  // Dates
SizedBox(
  height: 150,
  child: Scrollbar(
  controller: _scrollController,
  thumbVisibility: true,
  thickness: 6,
  radius: const Radius.circular(10),
  child: SingleChildScrollView(
    controller: _scrollController,

      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(7, (index) {
          final DateTime baseDate = DateTime(
            currentMonthDate.year,
            currentMonthDate.month,
            now.day,
          );
          final DateTime date = baseDate.add(Duration(days: index - 1));
          final bool isSelected =
              date.year == selectedDate.year &&
              date.month == selectedDate.month &&
              date.day == selectedDate.day;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedDate = date;
                });
              },
              child: _DateCircle(
                date.day.toString(),
                DateFormat('EEE').format(date),
                isSelected,
              ),
            ),
          );
        }),
      ),
    ),
  ),
),

            const SizedBox(height: 24),

            const Text(
              "Ongoing",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

           SizedBox(
  height: (endHourConst - startHourConst + 2) * hourHeight,
  child: Stack(
    children: [
      // HOURS COLUMN
     Column(
  children: List.generate(
    endHourConst - startHourConst + 1,
    (index) {
      final hour = startHourConst + index;
      final time = DateTime(0, 0, 0, hour);
      if (hour == 10) {
        return Column(
          children: [
            _hourItem(time),
            _hourItem(time), // second 10AM
          ],
        );
      }
      return _hourItem(time);
    },
  ),
),
      Positioned(
      top: ((10 - startHourConst + 1) * hourHeight),
        left: 60,
        right: 16,
        child: Row(
          children: const [
            CircleAvatar(
              radius: 5,
              backgroundColor: Color(0xFF8B78FF),
            ),
            SizedBox(width: 6),
            Expanded(
              child: Divider(
                thickness: 2,
                color: Color(0xFF8B78FF),
              ),
            ),
          ],
        ),
      ),
      // TASKS (POSITIONED BY TIME)
      ..._buildTasksForSelectedDay(),
    ],
  ),
),
          ],
        ),
       ),
      ), 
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
        currentIndex: 1,
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6C63FF),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
  if (index == 0) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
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
              color: const Color(0xFFD4E1F5),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "lib/images/Calendar.png",
              width: 18,
              height: 20,
              color: const Color(0xFF6C63FF),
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
              color: const Color(0xFFD4E1F5),
            ),
            label: "",
          ),
        ],
      ),
    ),
    Positioned(
  bottom: 0,
  left: MediaQuery.of(context).size.width * 0.32,
  child: Image.asset(
    "lib/images/Vector 1.png",
    width: 71,
    height: 21,
  ),
),
  ],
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
      
      margin: const EdgeInsets.only(bottom: 30),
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
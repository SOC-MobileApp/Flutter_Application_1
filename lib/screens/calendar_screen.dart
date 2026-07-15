import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/components/task_tile.dart';
import 'package:flutter_application_1/models/task_model.dart';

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
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 60,
        child: Text(
          DateFormat.j().format(time),
          style: TextStyle(
            color: Theme.of(context).textTheme.bodySmall?.color,
            fontSize: 12,
          ),
        ),
      ),
      Expanded(
        child: Divider(
          color: Theme.of(context).dividerColor,
          thickness: 1,
        ),
      ),
    ],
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
static const int startHourConst = 0;
static const int endHourConst = 23;
static const double hourHeight = 80;
final Map<int, List<Task>> tasksByDay = {
  -1: [
    Task(
      title: "Frontend Planning",
      names: "Saber & Mike",
      time: "9:00 AM - 10:00 AM",
      category: "review",
      avatars: [
        "lib/images/saber.jpg",
        "lib/images/mike.jpg",
      ],
    ),
  ],
  0: [
    Task(
      title: "Information Architecture",
      names: "Saber & Oro",
      time: "9:00 AM - 10:00 AM",
      category: "in_progress",
      avatars: [
        "lib/images/saber.jpg",
        "lib/images/oro.png",
      ],
    ),
    Task(
      title: "Software Testing",
      names: "Saber & Mike",
      time: "11:00 AM - 12:00 PM",
      category: "review",
      avatars: [
        "lib/images/saber.jpg",
        "lib/images/mike.jpg",
      ],
    ),
    Task(
      title: "Mobile App Design",
      names: "Mike & Oro",
      time: "1:00 PM - 2:00 PM",
      category: "ongoing",
      avatars: [
        "lib/images/mike.jpg",
        "lib/images/oro.png",
      ],
    ),
  ],
  1: [
    Task(
      title: "Client Meeting",
      names: "Oro & Mike",
      time: "9:00 AM - 10:00 AM",
      category: "ongoing",
      avatars: [
        "lib/images/oro.png",
        "lib/images/mike.jpg",
      ],
    ),
  ],
};
@override
  Widget build(BuildContext context) {
    final DateTime monthBase = currentMonthDate;
final String currentMonth = DateFormat('MMMM').format(monthBase);
List<Widget> _buildTasksForSelectedDay() {
  final int dayOffset =
      selectedDate.difference(DateTime(now.year, now.month, now.day)).inDays;
  final tasks = tasksByDay[dayOffset] ?? [];
  return tasks.map((task) {
 final startTimeString = task.time.split(" - ")[0];
final timeParts = startTimeString.split(" ");
final hm = timeParts[0].split(":");

int hour = int.parse(hm[0]);
int minute = int.parse(hm[1]);
String period = timeParts[1];

if (period == "PM" && hour != 12) hour += 12;
if (period == "AM" && hour == 12) hour = 0;

double timePosition = hour + (minute / 60.0);
double top = (timePosition - startHourConst) * hourHeight;
    return Positioned(
      top: top,
      left: 70,
      right: 16,
      child: TaskTile(
  title: task.title,
  names: task.names,
  time: task.time,
  color: task.color,
  avatars: task.avatars,
),
    );
  }).toList();
}
final nowTime = DateTime.now();
final currentTop =
    (nowTime.hour + nowTime.minute / 60 - startHourConst) * hourHeight;  
      return Padding(
        padding: const EdgeInsets.all(16),
       child: SingleChildScrollView(
  child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// header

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

            Text(
  "Ongoing",
  style: TextStyle(
    color: Theme.of(context).textTheme.bodyLarge?.color,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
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
      return _hourItem(time);
    },
  ),
),
      Positioned(
     top: currentTop,
        left: 60,
        right: 16,
        child: Row(
          children:  [
           Container(
  width: 10,
  height: 10,
  decoration: const BoxDecoration(
    color: Color(0xFF8B78FF),
    shape: BoxShape.circle,
  ),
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
  color: selected ? null : Theme.of(context).cardColor,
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
    color:  Theme.of(context).textTheme.bodyLarge?.color
  ),
),
const SizedBox(height: 10),
Text(
  name,
  style: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color:  Theme.of(context).textTheme.bodyLarge?.color
  ),
),
        ],
      ),
    );
  }
}
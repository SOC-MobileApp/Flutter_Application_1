import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import 'onboarding_screen.dart';
import 'package:intl/intl.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  final List<Widget> pages = [
    const HomeScreen(),
    const CalendarScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    const selectedColor = Color(0xFF6C63FF);
const unselectedColor = Color(0xFFD4E1F5);
    final theme = Theme.of(context);
    final now = DateTime.now();
final dayName = DateFormat('EEEE').format(now);
final fullDate = DateFormat('d MMMM').format(now);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OnboardingScreen(),
      ),
    );
  },
  icon: Image.asset(
    "lib/images/logout.png",
    width: 22,
    height: 22,
  ),
),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
       title: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      dayName,
      style: TextStyle(
        fontSize: 12,
        color: theme.textTheme.bodyLarge?.color,
      ),
    ),
    Text(
      fullDate,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: theme.textTheme.bodyLarge?.color,
      ),
    ),
  ],
),
        actions: [
          Switch(
            value: context.watch<ThemeProvider>().isDark,
            onChanged: (_) {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: theme.iconTheme.color),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("lib/images/profile.png"),
            ),
          ),
        ],
      ),
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6C63FF),
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                "lib/images/Home.png",
                width: 24,
                height: 24,
                color: currentIndex == 0
    ? selectedColor
    : unselectedColor,
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "lib/images/Calendar.png",
                width: 18,
                height: 20,
               color: currentIndex == 1
    ? selectedColor
    : unselectedColor,
              ),
              label: "",
            ),
           BottomNavigationBarItem( 
            icon: Image.asset( 
              "lib/images/Chat.png", 
              width: 20, 
              height: 20, 
              color: currentIndex == 2
    ? selectedColor
    : unselectedColor,
              ), 
              label: "", 
              ), 
              BottomNavigationBarItem( 
                icon: Image.asset( 
                  "lib/images/Profile_icon.png", 
                  width: 16, 
                  height: 20, 
                 color: currentIndex == 3
    ? selectedColor
    : unselectedColor,
                  ), 
                  label: "", 
                  ),
          ],
        ),
      ),
    );
  }
}
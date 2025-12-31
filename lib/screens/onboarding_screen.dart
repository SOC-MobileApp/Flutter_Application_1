import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  final List<Map<String, dynamic>> pages = [
  {
    "title": "Building Better Workplaces",
    "subtitle":
        "Create a unique emotional story that describes better than words",
    "image": "lib/images/onboarding_1.png",
    "color": Colors.purple,
  },
  {
    "title": "Manage your tasks",
    "subtitle": "Organize all your daily tasks in one place",
    "image": "lib/images/onboarding_2.png",
    "color": Colors.green,
  },
  {
    "title": "Stay productive",
    "subtitle": "Track progress and stay focused every day",
    "image": "lib/images/onboarding_3.png",
    "color": Colors.orange,
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return _buildPage(
                  pages[index]["title"],
                  pages[index]["subtitle"],
                  pages[index]["image"],
                  pages[index]["color"],
                );
              },
            ),
          ),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(
    pages.length,
    (index) => AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(4),
      height: 8,
      width: _currentPage == index ? 20 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? pages[_currentPage]["color"]
            : Colors.grey,
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  ),
),

const SizedBox(height: 24),

// NEXT-ის და BACK BUTTONS 
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 24),
  child: Row(
    children: [
      if (_currentPage > 0)
        TextButton(
          onPressed: () {
            _controller.previousPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
          },
          child: const Text("Back"),
        ),

      const Spacer(),

      ElevatedButton(
  onPressed: () {
    if (_currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    }
  },
  child: Text(
    _currentPage == pages.length - 1
        ? "Get Started"
        : "Next",
  ),
),
    ],
  ),
),

const SizedBox(height: 40),

        ],
      ),
    );
  }

  Widget _buildPage(String title, String subtitle, String imagePath, Color color) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
  imagePath,
  height: 260,
  fit: BoxFit.contain,
),

          const SizedBox(height: 40),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
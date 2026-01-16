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
    "color": Color(0xFF6C63FF),
  },
  {
    "title": "Manage your tasks",
    "subtitle": "Organize all your daily tasks in one place",
    "image": "lib/images/onboarding_2.png",
    "color": Color(0xFF4CAF50),
  },
  {
    "title": "Stay productive",
    "subtitle": "Track progress and stay focused every day",
    "image": "lib/images/onboarding_3.png",
    "color": Color(0xFFFF9800),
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
                );
              },
            ),
          ),

Transform.translate(
  offset: const Offset(0, -320),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(
    pages.length,
    (index) => GestureDetector(
      onTap: () {
        _controller.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.ease,
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.all(6),
        height: 8,
        width: _currentPage == index ? 24 : 8,
        decoration: BoxDecoration(
          color: _currentPage == index
              ? pages[_currentPage]["color"]
              : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    ),
  ),
),
),
const SizedBox(height: 32),
const SizedBox(height: 24),
const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildPage(String title, String subtitle, String imagePath) {
  return SizedBox.expand(
  child: Stack(
    children: [
      // image
     Positioned(
  top: 0,
  left: 0,
  right: 0,
  child: SizedBox(
    height: 380,
    child: Image.asset(
      imagePath,
      fit: BoxFit.contain, 
      alignment: Alignment.topCenter,
    ),
  ),
),

      // white card
      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Container(
          height: 330,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(30),
            ),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Color(0xFFF8F7FF),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const SizedBox(height: 48),

                // title
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 37,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    letterSpacing: -0.8,
                    color: Color(0xFF2F394B),
                  ),
                ),

                const SizedBox(height: 20),

                // subtitle
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF8D8D8D),
                  ),
                ),

                const Spacer(),

                // get started button
                Container(
                  width: 295,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF8B78FF),
                        Color(0xFF5451D6),
                      ],
                    ),
                  ),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Get Started",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    ],
  ),
  );
}
}
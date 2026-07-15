import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final String time;
  final String title;
  final String names;
  final Color color;
  final List<String> avatars;

  const TaskTile({
    super.key,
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
          Text(title,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(names,
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: avatars
                    .map((img) => CircleAvatar(
                          radius: 10,
                          backgroundImage: AssetImage(img),
                        ))
                    .toList(),
              ),
              Text(time,
                  style: const TextStyle(color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}
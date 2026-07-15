import 'package:flutter/material.dart';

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
            Text(number,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
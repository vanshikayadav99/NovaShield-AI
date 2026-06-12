import 'package:flutter/material.dart';

class GreetingSection extends StatelessWidget {
  const GreetingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Good Morning 👋",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          SizedBox(height: 8),

          Text(
            "Enterprise Security Dashboard",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          )

        ],
      ),
    );
  }
}
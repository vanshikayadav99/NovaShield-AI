import 'package:flutter/material.dart';

class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xff1A6DFF),
              Color(0xff4CC9F0),
            ],
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Column(
          children: [

            Text(
              "Enterprise Health Score",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 17,
              ),
            ),

            SizedBox(height: 15),

            Text(
              "93%",
              style: TextStyle(
                color: Colors.white,
                fontSize: 54,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Icon(
                  Icons.check_circle,
                  color: Colors.white,
                ),

                SizedBox(width: 8),

                Text(
                  "System Healthy",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                )

              ],
            )

          ],
        ),
      ),
    );
  }
}
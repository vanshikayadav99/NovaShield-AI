import 'package:flutter/material.dart';
import 'ai_agent_screen.dart';

class AIReportScreen extends StatelessWidget {
  const AIReportScreen({super.key});

  Widget infoTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF102A52),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4CC9F0)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07152D),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "AI Investigation Report",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF102A52),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [

                  Icon(
                    Icons.verified,
                    color: Colors.green,
                    size: 60,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Investigation Completed",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "AI Copilot analyzed enterprise activity successfully.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  )

                ],
              ),
            ),

            const SizedBox(height: 25),

            infoTile(Icons.warning, "Detected Risks", "3"),
            infoTile(Icons.security, "Threat Level", "High"),
            infoTile(Icons.analytics, "Confidence", "98%"),
            infoTile(Icons.timer, "Analysis Time", "2.4 sec"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AIAgentScreen(),
                    ),
                  );

                },
                child: const Text(
                  "Open AI Agent Center",
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';

class AIAgentScreen extends StatefulWidget {
  const AIAgentScreen({super.key});

  @override
  State<AIAgentScreen> createState() => _AIAgentScreenState();
}

class _AIAgentScreenState extends State<AIAgentScreen> {
  final List<double> progress = [1.0, .72, .85, 1.0, .45];

  final List<String> status = [
    "Active",
    "Running",
    "Processing",
    "Ready",
    "Learning"
  ];

  final List<String> subtitle = [
    "Collecting enterprise data...",
    "Analyzing anomalies...",
    "Predicting business impact...",
    "Preparing recommendations...",
    "Learning from incidents..."
  ];

  bool refreshing = false;

  Future<void> refreshAgents() async {
    setState(() {
      refreshing = true;

      progress.setAll(0, [0, 0, 0, 0, 0]);

      status.setAll(0, [
        "Starting",
        "Waiting",
        "Waiting",
        "Waiting",
        "Waiting",
      ]);
    });

    for (int i = 0; i < 5; i++) {
      await Future.delayed(const Duration(milliseconds: 700));

      setState(() {
        progress[i] = [1.0, .72, .85, 1.0, .45][i];

        status[i] = [
          "Active",
          "Running",
          "Processing",
          "Ready",
          "Learning"
        ][i];
      });
    }

    setState(() {
      refreshing = false;
    });
  }

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 400), refreshAgents);
  }

  Widget card(
      Color color,
      IconData icon,
      String title,
      String sub,
      double value,
      String stat,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff102A52),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [

          Row(
            children: [

              CircleAvatar(
                radius: 24,
                backgroundColor: color.withOpacity(.15),
                child: Icon(icon, color: color),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      sub,
                      style: const TextStyle(
                        color: Colors.white60,
                      ),
                    ),

                  ],
                ),
              ),

              Text(
                stat,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              )

            ],
          ),

          const SizedBox(height: 15),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 8,
              backgroundColor: Colors.white12,
              color: color,
            ),
          ),

          const SizedBox(height: 8),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${(value * 100).toInt()}%",
              style: const TextStyle(color: Colors.white70),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff07152D),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "AI Agent Control Center",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xff102A52),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [

                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "System Status : All Agents Active",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )

                ],
              ),
            ),

            const SizedBox(height: 25),

            card(
              Colors.green,
              Icons.visibility,
              "Sense Agent",
              subtitle[0],
              progress[0],
              status[0],
            ),

            card(
              Colors.orange,
              Icons.analytics,
              "Analyze Agent",
              subtitle[1],
              progress[1],
              status[1],
            ),

            card(
              Colors.blue,
              Icons.trending_up,
              "Predict Agent",
              subtitle[2],
              progress[2],
              status[2],
            ),

            card(
              Colors.purple,
              Icons.psychology,
              "Response Agent",
              subtitle[3],
              progress[3],
              status[3],
            ),

            card(
              Colors.teal,
              Icons.school,
              "Learning Agent",
              subtitle[4],
              progress[4],
              status[4],
            ),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xff102A52),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [

                  Text(
                    "Enterprise AI Health",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "98.7%",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  )

                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: refreshing ? null : refreshAgents,
                icon: const Icon(Icons.refresh),
                label: Text(
                  refreshing ? "Refreshing..." : "Refresh Agents",
                ),
              ),
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }
}
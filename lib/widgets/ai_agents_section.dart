import 'package:flutter/material.dart';

class AiAgentsSection extends StatelessWidget {
  const AiAgentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "AI Agents",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          _agent("Sense Agent", true),
          _agent("Collect Data", true),
          _agent("Analyze Risk", false, running: true),
          _agent("Predict Impact", false),
          _agent("Response Agent", false),
        ],
      ),
    );
  }

  Widget _agent(String name, bool done, {bool running = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xff0F1E33),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            done
                ? Icons.check_circle
                : running
                    ? Icons.autorenew
                    : Icons.circle_outlined,
            color: done
                ? Colors.green
                : running
                    ? Colors.yellow
                    : Colors.grey,
          ),
          const SizedBox(width: 10),
          Text(
            name,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
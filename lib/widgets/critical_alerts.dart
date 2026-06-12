import 'package:flutter/material.dart';
import '../screens/finance_risk_screen.dart';
class CriticalAlerts extends StatelessWidget {
  const CriticalAlerts({super.key});

  Widget alertCard(
      BuildContext context,
      Color color,
      IconData icon,
      String title,
      String subtitle,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const FinanceRiskScreen(),
  ),
);// Finance Risk Screen later
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF102A52),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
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
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white54,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Critical Alerts",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          alertCard(
            context,
            Colors.red,
            Icons.warning,
            "Firewall Attack Detected",
            "High Priority",
          ),

          alertCard(
            context,
            Colors.orange,
            Icons.security,
            "2 Devices Need Updates",
            "Medium Priority",
          ),

          alertCard(
            context,
            Colors.green,
            Icons.check_circle,
            "Backup Completed",
            "Safe",
          ),
        ],
      ),
    );
  }
}
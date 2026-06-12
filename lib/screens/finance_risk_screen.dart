import 'package:flutter/material.dart';
import 'investigation_screen.dart';
class FinanceRiskScreen extends StatelessWidget {
  const FinanceRiskScreen({super.key});

  Widget riskTile(
      IconData icon,
      Color color,
      String title,
      String value,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF102A52),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          CircleAvatar(
            radius: 22,
            backgroundColor: color.withOpacity(.15),
            child: Icon(icon,color: color),
          ),

          const SizedBox(width:15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize:16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize:18,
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
          "Finance Risk Details",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Container(

              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: const Color(0xFF102A52),

                borderRadius: BorderRadius.circular(20),

              ),

              child: const Column(

                children: [

                  Text(
                    "Overall Risk Score",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize:18,
                    ),
                  ),

                  SizedBox(height:12),

                  Text(
                    "78%",
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize:48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height:8),

                  Text(
                    "HIGH RISK",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  )

                ],
              ),
            ),

            const SizedBox(height:25),

            const Text(
              "Risk Breakdown",
              style: TextStyle(
                color: Colors.white,
                fontSize:22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height:18),

            riskTile(Icons.credit_card, Colors.red, "Fraud Transactions", "12"),

            riskTile(Icons.account_balance, Colors.orange, "Unusual Payments", "8"),

            riskTile(Icons.trending_down, Colors.blue, "Credit Risk", "Medium"),

            riskTile(Icons.gavel, Colors.purple, "Compliance Issues", "3"),

            const SizedBox(height:25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF102A52),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "AI Recommendation",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize:18,
                    ),
                  ),

                  SizedBox(height:10),

                  Text(
                    "Multiple high-value transactions were detected outside normal business hours.",
                    style: TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height:30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A6DFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const InvestigationScreen(),
    ),
  );
},
                child: const Text(
                  "Start Investigation",
                  style: TextStyle(fontSize:18),
                ),
              ),
            ),

            const SizedBox(height:20),

          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'ai_report_screen.dart';

class InvestigationScreen extends StatelessWidget {
  const InvestigationScreen({super.key});

  Widget stepTile(
      Color color,
      IconData icon,
      String title,
      String status,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF102A52),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          CircleAvatar(
            backgroundColor: color.withOpacity(.15),
            child: Icon(icon,color: color),
          ),

          const SizedBox(width:15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Text(
            status,
            style: TextStyle(
              color: color,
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
        title: const Text(
          "Investigation",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Copilot Investigation",
              style: TextStyle(
                color: Colors.white,
                fontSize:24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height:25),

            stepTile(
              Colors.green,
              Icons.check_circle,
              "Collecting Logs",
              "Done",
            ),

            stepTile(
              Colors.blue,
              Icons.analytics,
              "Analyzing Events",
              "Running",
            ),

            stepTile(
              Colors.orange,
              Icons.psychology,
              "Finding Root Cause",
              "Processing",
            ),

            stepTile(
              Colors.purple,
              Icons.auto_fix_high,
              "Generating AI Report",
              "Pending",
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height:55,
              child: ElevatedButton(
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AIReportScreen(),
                    ),
                  );
                },
                child: const Text("Generate AI Report"),
              ),
            )

          ],
        ),
      ),
    );
  }
}
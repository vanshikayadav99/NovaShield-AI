import 'package:flutter/material.dart';

class CopilotScreen extends StatefulWidget {
  const CopilotScreen({super.key});

  @override
  State<CopilotScreen> createState() => _CopilotScreenState();
}

class _CopilotScreenState extends State<CopilotScreen> {
  final TextEditingController controller = TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {
      "isUser": false,
      "text":
          "👋 Welcome to NovaShield AI Copilot.\n\nI can analyze risks, investigate incidents and provide enterprise recommendations."
    }
  ];

  bool typing = false;

  void sendMessage() async {
    if (controller.text.trim().isEmpty) return;

    String msg = controller.text;

    setState(() {
      messages.add({
        "isUser": true,
        "text": msg,
      });

      typing = true;
    });

    controller.clear();

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      typing = false;

      messages.add({
        "isUser": false,
        "text":
            "✅ Analysis Complete\n\nPotential financial anomaly detected.\n\nRisk Level : HIGH\n\nRecommended Action:\nStart Investigation immediately."
      });
    });
  }

  Widget bubble(bool user, String text) {
    return Align(
      alignment:
          user ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: user
              ? const Color(0xff1A6DFF)
              : const Color(0xff102A52),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget suggestion(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ActionChip(
        label: Text(text),
        onPressed: () {
          controller.text = text;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff07152D),

      appBar: AppBar(
        title: const Text("NovaShield Copilot"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Column(
        children: [

          SizedBox(
            height: 55,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              children: [

                suggestion("Analyze today's risks"),

                suggestion("Generate report"),

                suggestion("Show anomalies"),

                suggestion("Predict impact"),

              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: messages.length,
              itemBuilder: (context, index) {

                return bubble(
                  messages[index]["isUser"],
                  messages[index]["text"],
                );

              },
            ),
          ),

          if (typing)
            const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "NovaShield AI is thinking...",
                style: TextStyle(color: Colors.white70),
              ),
            ),

          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xff102A52),
            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Ask NovaShield AI...",
                      hintStyle:
                          const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: const Color(0xff07152D),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                FloatingActionButton(
                  mini: true,
                  backgroundColor: const Color(0xff1A6DFF),
                  onPressed: sendMessage,
                  child: const Icon(Icons.send),
                )

              ],
            ),
          )
        ],
      ),
    );
  }
}
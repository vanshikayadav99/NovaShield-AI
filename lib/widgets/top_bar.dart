import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [

          const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xff1A6DFF),
            child: Icon(
              Icons.shield,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 15),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "NovaShield AI",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),

                Text(
                  "Enterprise Security",
                  style: TextStyle(
                    color: Colors.white60,
                  ),
                ),

              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xff102A52),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
          )

        ],
      ),
    );
  }
}
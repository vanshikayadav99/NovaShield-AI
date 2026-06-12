import 'package:flutter/material.dart';

class CustomProgressRing extends StatelessWidget {
  final double progress;
  final String text;

  const CustomProgressRing({
    super.key,
    required this.progress,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170,
      height: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [

          SizedBox(
            width: 170,
            height: 170,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 10,
              backgroundColor: const Color(0xFF1D3A63),
              valueColor: const AlwaysStoppedAnimation(
                Color(0xFF4CC9F0),
              ),
            ),
          ),

          Container(
            width: 135,
            height: 135,
            decoration: const BoxDecoration(
              color: Color(0xFF07152D),
              shape: BoxShape.circle,
            ),
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Health Score",
                style: TextStyle(
                  color: Colors.white70,
                ),
              )

            ],
          )

        ],
      ),
    );
  }
}
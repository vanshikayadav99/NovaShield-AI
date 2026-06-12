import 'package:flutter/material.dart';

import '../widgets/top_bar.dart';
import '../widgets/greeting_section.dart';
import '../widgets/health_score_card.dart';
import '../widgets/critical_alerts.dart';
import '../widgets/ai_agents_section.dart';
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07152D),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [

              TopBar(),

              SizedBox(height: 25),

              GreetingSection(),

              SizedBox(height: 25),

              HealthScoreCard(),

              SizedBox(height: 30),

              CriticalAlerts(),

              SizedBox(height: 40),
              AiAgentsSection(),

SizedBox(height: 40),

            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget tile(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF102A52),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1A6DFF).withOpacity(.2),
          child: Icon(icon, color: const Color(0xFF4CC9F0)),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white60),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white54,
          size: 18,
        ),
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
        title: const Text("Settings"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFF1A6DFF),
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 45,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Enterprise Admin",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "admin@novashield.ai",
              style: TextStyle(
                color: Colors.white60,
              ),
            ),

            const SizedBox(height: 30),

            tile(
              Icons.person_outline,
              "Profile",
              "Manage account details",
            ),

            tile(
              Icons.notifications_none,
              "Notifications",
              "Alerts & Updates",
            ),

            tile(
              Icons.security,
              "Security",
              "Enterprise Security Settings",
            ),

            tile(
              Icons.palette_outlined,
              "Appearance",
              "Dark Theme",
            ),

            tile(
              Icons.info_outline,
              "About",
              "NovaShield AI v1.0",
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class YogaPage extends StatelessWidget {
  const YogaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade100,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: Text(
          "YOGA",
          style: GoogleFonts.hammersmithOne(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "LEVELS =",
              style: GoogleFonts.hammersmithOne(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            /// Easy Plan
            YogaPlanCard(
              title: "EASY PLAN",
              description:
              "A simple yoga session of 20–30 minutes can start with slow breathing... finish with Savasana, lying flat to relax and focus on your breath.",
              color: Colors.green.shade200,
              icon: Icons.self_improvement,
            ),
            const SizedBox(height: 16),

            /// Normal Plan
            YogaPlanCard(
              title: "NORMAL PLAN",
              description:
              "A normal yoga session, lasting about 45–60 minutes, begins with mindful breathing... finish with Savasana for relaxation.",
              color: Colors.green.shade300,
              icon: Icons.accessibility_new,
            ),
            const SizedBox(height: 16),

            /// Hard Plan
            YogaPlanCard(
              title: "HARD PLAN",
              description:
              "A harder yoga session of 30–45 minutes begins with focused breathing... finish with a powerful backbend, then Savasana for recovery.",
              color: Colors.green.shade400,
              icon: Icons.fitness_center,
            ),
            const SizedBox(height: 16),

            /// Super Flexible
            YogaPlanCard(
              title: "SUPER FLEXIBLE",
              description:
              "A yoga session for super flexibility, lasting 40–60 minutes, with deeper stretches... finish with Savasana to absorb the practice.",
              color: Colors.green.shade600,
              icon: Icons.accessibility,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      /// Return to Homepage button
      bottomNavigationBar: Container(
        color: Colors.green.shade800,
        child: SafeArea(
          child: TextButton.icon(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
            label: Text(
              "Return to Homepage",
              style: GoogleFonts.hammersmithOne(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class YogaPlanCard extends StatelessWidget {
  final String title;
  final String description;
  final Color color;
  final IconData icon;

  const YogaPlanCard({
    Key? key,
    required this.title,
    required this.description,
    required this.color,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Text bagian kiri
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.hammersmithOne(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: GoogleFonts.hammersmithOne(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          /// Icon besar kanan
          Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Icon(
              icon,
              size: 60,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

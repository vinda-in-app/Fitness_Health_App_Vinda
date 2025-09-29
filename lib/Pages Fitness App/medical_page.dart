import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicalPage extends StatelessWidget {
  const MedicalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// Title
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.medical_services,
                    color: Colors.purple, size: 32),
                const SizedBox(width: 8),
                Text(
                  "MEDICAL TIPS",
                  style: GoogleFonts.hammersmithOne(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Grid Menu (pakai FeatureCard)
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: const [
                  FeatureCard(title: "GLUCOSE\nCHECK UP", icon: Icons.bloodtype),
                  FeatureCard(title: "HEALTH\nCHECK UP", icon: Icons.assignment),
                  FeatureCard(
                      title: "BLOOD PRESSURE\nCHECK UP",
                      icon: Icons.monitor_heart),
                  FeatureCard(title: "EXERCISE\nTIPS", icon: Icons.lightbulb),
                  FeatureCard(
                      title: "CONSULT\nNUTRITIONS",
                      icon: Icons.restaurant_menu),
                  FeatureCard(
                      title: "MENTAL HEALTH\nCONSULT",
                      icon: Icons.psychology),
                ],
              ),
            ),

            /// Bottom Button
            Container(
              margin: const EdgeInsets.all(20),
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: Text(
                  "Return to Home Page",
                  style: GoogleFonts.hammersmithOne(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable FeatureCard
class FeatureCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const FeatureCard({Key? key, required this.title, required this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.purple.shade200,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          // aksi saat diklik (misalnya buka detail)
        },
        borderRadius: BorderRadius.circular(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 60, color: Colors.white),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.hammersmithOne(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

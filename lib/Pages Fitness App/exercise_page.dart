import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExercisePage extends StatelessWidget {
  final List<int> statistics = [8, 12, 15, 20, 30, 40, 60]; // data dummy

  final List<Color> statColors = [
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.brown,
    Colors.pink,
    Colors.redAccent,
    Colors.purple,
  ];

  final List<String> days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday"
  ];

  ExercisePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1E6), // background soft
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "EXERCISE",
                style: GoogleFonts.hammersmithOne(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              /// 3 Card Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _infoCard(Icons.directions_walk, "10,000", "STEPS"),
                  _infoCard(Icons.favorite, "96 BPM", "PER MINUTE"),
                  _infoCard(Icons.local_fire_department, "4,115", "CALORIES"),
                ],
              ),

              const SizedBox(height: 20),
              Text(
                "STATISTICS",
                style: GoogleFonts.hammersmithOne(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              /// Statistik sederhana manual
              SizedBox(
                height: 200,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(statistics.length, (index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          height: statistics[index].toDouble() * 2,
                          width: 20,
                          color: statColors[index],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          days[index].substring(0, 3),
                          style: GoogleFonts.hammersmithOne(fontSize: 12),
                        )
                      ],
                    );
                  }),
                ),
              ),

              const SizedBox(height: 20),

              /// === Workout Challenge Card ===
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade100, // background kuning
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.pink.shade900, // border maroon
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "PERSONALIZE PLAN =",
                        style: GoogleFonts.hammersmithOne(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink.shade900,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Center(
                      child: Text(
                        "Workout at Home Challenge",
                        style: GoogleFonts.hammersmithOne(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Center(
                      child: Text(
                        "Challenge List to do =",
                        style: GoogleFonts.hammersmithOne(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    _challengeItem("1. Jumping Jacks 20 Seconds"),
                    _challengeItem("2. Squat Jump 20 Seconds"),
                    _challengeItem("3. Push Up 10 Seconds"),
                    _challengeItem("4. Lunges 20 Seconds"),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// Custom Bottom Button
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.pink, width: 2),
                    backgroundColor: Colors.pink.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // Balik ke homepage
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

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: 100,
      decoration: BoxDecoration(
        color: Colors.yellow.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.brown),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.hammersmithOne(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            label,
            style: GoogleFonts.hammersmithOne(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _challengeItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text(
        text,
        style: GoogleFonts.hammersmithOne(
          fontSize: 15,
          color: Colors.black87,
        ),
      ),
    );
  }
}

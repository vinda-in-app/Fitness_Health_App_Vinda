import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class DietPlanPage extends StatefulWidget {
  const DietPlanPage({super.key});

  @override
  State<DietPlanPage> createState() => _DietPlanPageState();
}

class _DietPlanPageState extends State<DietPlanPage> {
  final breakfastCtrl = TextEditingController();
  final lunchCtrl = TextEditingController();
  final dinnerCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textStyle = GoogleFonts.hammersmithOne(fontSize: 16);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4FC3F7), Color(0xFF1565C0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// TITLE
              Text(
                "DIET PLAN",
                style: GoogleFonts.hammersmithOne(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),

              /// PIE CHART MANUAL
              SizedBox(
                height: 220,
                child: CustomPaint(
                  painter: PieChartPainter(),
                  child: Center(
                    child: Text(
                      "",
                      style: textStyle,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              /// EXPANDABLE LIST
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    _buildMealCard("Breakfast", breakfastCtrl),
                    const SizedBox(height: 12),
                    _buildMealCard("Lunch", lunchCtrl),
                    const SizedBox(height: 12),
                    _buildMealCard("Dinner", dinnerCtrl),
                  ],
                ),
              ),

              /// RETURN BUTTON
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF07305F),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "RETURN TO HOME PAGE",
                      style: GoogleFonts.hammersmithOne(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealCard(String title, TextEditingController ctrl) {
    final textStyle = GoogleFonts.hammersmithOne(fontSize: 16);
    return Card(
      color: Colors.cyanAccent.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$title =", style: textStyle.copyWith(fontSize: 20)),
            const SizedBox(height: 8),
            TextField(
              controller: ctrl,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Insert foods for $title",
                hintStyle: textStyle.copyWith(color: Colors.grey, fontSize: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            const SizedBox(height: 8),
            Text("Total Carbohydrates : ...", style: textStyle.copyWith(fontSize: 14)),
            Text("Total Protein : ...", style: textStyle.copyWith(fontSize: 14)),
            Text("Total Fat : ...", style: textStyle.copyWith(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

/// 🎨 Custom Painter untuk Pie Chart
class PieChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    double startAngle = -pi / 2;

    // Carbohydrates 62.5%
    paint.color = Colors.indigo;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.625, true, paint);
    startAngle += 2 * pi * 0.625;

    // Protein 25%
    paint.color = Colors.blueAccent;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.25, true, paint);
    startAngle += 2 * pi * 0.25;

    // Fats 12.5%
    paint.color = Colors.blue.shade900;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.125, true, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

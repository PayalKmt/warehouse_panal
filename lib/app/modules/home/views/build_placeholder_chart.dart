import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BuildPlaceholderChart extends StatelessWidget {
  final String label;
  final List<double> data;
  final bool isDonut;
  final bool isLine;

  const BuildPlaceholderChart({
    super.key,
    required this.label,
    required this.data,
    this.isDonut = false,
    this.isLine = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isDonut
                  ? Icons.pie_chart_outline
                  : (isLine ? Icons.show_chart : Icons.bar_chart),
              size: 48,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.inter(color: Colors.grey[500]),
            ),
            const SizedBox(height: 4),
            Text(
              'Data points: ${data.length}',
              style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500]),
            ),
            // Integration with real chart library like fl_chart can be added here.
          ],
        ),
      ),
    );
  }
}

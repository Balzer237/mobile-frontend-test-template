import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MonthlyBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Align(alignment: Alignment.centerLeft, child: Text("Sales", style: TextStyle(fontWeight: FontWeight.bold))),
            SizedBox(height: 20),
            Expanded(
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(show: false),
                  gridData: FlGridData(show: false),
                  barGroups: [
                    _makeGroupData(0, 5, Colors.blue.withOpacity(0.5)),
                    _makeGroupData(1, 8, Colors.blue.withOpacity(0.5)),
                    _makeGroupData(2, 12, Colors.blue),
                    _makeGroupData(3, 7, Colors.blue.withOpacity(0.5)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Text("2100", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("12% higher than last month", style: TextStyle(fontSize: 10)),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y, Color color) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: color, width: 12, borderRadius: BorderRadius.circular(4))
    ]);
  }
}
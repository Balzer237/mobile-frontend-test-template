import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';


class ChartStats {
  final String label;
  final String value;
  final Color color;

  ChartStats({required this.label, required this.value, required this.color});
}

// Données Mockées pour le test
final List<ChartStats> mockChartStats = [
  ChartStats(label: "Overall Sales", value: "12 Millions", color: Colors.blue),
  ChartStats(label: "Overall Earnings", value: "78 Millions", color: Colors.green),
  ChartStats(label: "Overall Revenue", value: "60 Millions", color: Colors.orange),
  ChartStats(label: "New Customers", value: "23k", color: Colors.blueAccent),
];

class SalesLineChart extends StatelessWidget {
  final List<ChartStats> stats;
  final List<FlSpot> spots;

  const SalesLineChart({
    super.key,
    required this.stats,
    required this.spots
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isNarrow = constraints.maxWidth < 600;

        return Card(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: isNarrow
                ? Column(
              children: [
                _buildStatsLegend(isNarrow: true),
                const SizedBox(height: 20),
                _buildChartContainer(height: 150),
              ],
            )
                : Row(
              children: [
                Expanded(flex: 1, child: _buildStatsLegend(isNarrow: false)),
                const SizedBox(width: 10),
                Expanded(flex: 3, child: _buildChartContainer()),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- WIDGET : LÉGENDE TEXTUELLE ---
  Widget _buildStatsLegend({required bool isNarrow}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Grid pour les stats si on est en mode étroit pour gagner de la place
        if (isNarrow)
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: stats.map((item) => _buildStatItem(item)).toList(),
          )
        else
          ...stats.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: _buildStatItem(item),
          ))

      ],
    );
  }

  // Sous-composant pour un item de statistique
  Widget _buildStatItem(ChartStats item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: item.color, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Text(item.label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 4),
        Text(item.value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }

  // --- WIDGET : LE GRAPHIQUE ---
  Widget _buildChartContainer({double? height}) {
    return SizedBox(
      height: height, // Utiliser une hauteur fixe si on est dans une Column
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'];
                  if (value.toInt() >= 0 && value.toInt() < months.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(months[value.toInt()], style: const TextStyle(color: Colors.grey, fontSize: 10)),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 35,
                getTitlesWidget: (value, meta) {
                  return Text('${value.toInt()}M', style: const TextStyle(color: Colors.grey, fontSize: 10));
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.blue.withOpacity(0.2), Colors.blue.withOpacity(0.01)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
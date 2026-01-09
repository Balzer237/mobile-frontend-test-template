import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuuu/widgets/linechart.dart';

void main() {
  // Données de test (Mocks)
  final mockStats = [
    ChartStats(label: "Test Sales", value: "10M", color: Colors.blue),
    ChartStats(label: "Test Revenue", value: "50M", color: Colors.green),
  ];

  final mockSpots = [
    const FlSpot(0, 10),
    const FlSpot(1, 20),
    const FlSpot(2, 15),
  ];

  group('Tests du widget SalesLineChart', () {

    testWidgets('Doit afficher les statistiques de légende à gauche', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SalesLineChart(stats: mockStats, spots: mockSpots),
          ),
        ),
      );

      // Vérifie que les labels et valeurs des stats sont présents
      expect(find.text("Test Sales"), findsOneWidget);
      expect(find.text("10M"), findsOneWidget);
      expect(find.text("Test Revenue"), findsOneWidget);
      expect(find.text("50M"), findsOneWidget);

      // Vérifie la présence du bouton de rapport
      expect(find.text("View Reports"), findsOneWidget);
    });

    testWidgets('Doit afficher les titres des mois sur l\'axe X', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SalesLineChart(stats: mockStats, spots: mockSpots),
          ),
        ),
      );

      // Vérifie que les mois (Jan, Feb, Mar...) définis dans le widget sont rendus
      expect(find.text("Jan"), findsOneWidget);
      expect(find.text("Feb"), findsOneWidget);
    });

    testWidgets('Le graphique doit réagir au toucher (Tooltip)', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SalesLineChart(stats: mockStats, spots: mockSpots),
          ),
        ),
      );

      // 1. On cherche le widget LineChart
      final chartFinder = find.byType(LineChart);
      expect(chartFinder, findsOneWidget);

      // 2. On simule un appui long ou un survol sur le centre du graphique
      // Remarque : Dans les tests fl_chart, on utilise souvent le décalage (Offset)
      await tester.tapAt(tester.getCenter(chartFinder));
      await tester.pumpAndSettle(); // On attend la fin de l'animation du tooltip


    });
  });
}
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:uuuu/models/kpiData.dart';
import 'package:uuuu/models/order.dart';
import 'package:uuuu/widgets/barchat.dart';
import 'package:uuuu/widgets/drawer.dart';
import 'package:uuuu/widgets/kpiCard.dart';
import 'package:uuuu/widgets/linechart.dart';
import 'package:uuuu/widgets/ordersTables.dart';
class Dashboard extends StatelessWidget {

  static List<ChartStats> get getMockStats => [
    ChartStats(
      label: "Overall Sales",
      value: "12 Millions",
      color: const Color(0xFF2196F3),
    ),
    ChartStats(
      label: "Overall Earnings",
      value: "78 Millions",
      color: const Color(0xFF4CAF50),
    ),
    ChartStats(
      label: "Overall Revenue",
      value: "60 Millions",
      color: const Color(0xFFFF9800),
    ),
    ChartStats(
      label: "New Customers",
      value: "23,450",
      color: const Color(0xFFE91E63),
    ),
  ];

  // 2. Points pour la courbe (Coordonnées X, Y)
  // X: 0 = Jan, 1 = Feb, 2 = Mar...
  // Y: Valeur en Millions
  static List<FlSpot> get getMockSpots => [
    const FlSpot(0, 5),   // Jan
    const FlSpot(1, 8.5), // Feb
    const FlSpot(2, 7),   // Mar
    const FlSpot(3, 12),  // Apr
    const FlSpot(4, 9),   // May
    const FlSpot(5, 15),  // Jun
    const FlSpot(6, 13.5),// Jul
  ];
  final List<Order> mockOrders = [
    Order(
      customer: Customer(
        name: "Ellie Collins",
        avatarUrl: "https://i.pravatar.cc/150?u=ellie",
      ),
      product: Product(
        name: "Ginger Snacks",
        imageUrl: "https://images.unsplash.com/photo-1590080875515-8a3a8dc5735e?w=100&q=80",
      ),
      userId: "A#6527",
      date: "12/12/2021",
      amount: 14.00,
      status: "Paid",
    ),


  ];

  final List<KpiData> mockKpis = [
    KpiData(title: "Sales", value: "250k", icon: Icons.shopping_bag_outlined, color: Colors.orange),
    KpiData(title: "Customers", value: "2.4m", icon: Icons.person_outline, color: Colors.blue),
    KpiData(title: "Products", value: "1.5k", icon: Icons.inventory_2_outlined, color: Colors.amber),
    KpiData(title: "Revenue", value: "\$180m", icon: Icons.account_balance_wallet_outlined, color: Colors.green),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3F6F9),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 10),
            LayoutBuilder(builder: (context, constraints) {
              // Sur écran large : 4 colonnes. Sur mobile : 2 colonnes.
              int crossAxisCount = constraints.maxWidth > 800 ? 4 : 2;
              return GridView.builder(
                shrinkWrap: true, // Important dans un SingleChildScrollView
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  mainAxisExtent: 90, // Hauteur fixe pour les cartes
                ),
                itemCount: mockKpis.length,
                itemBuilder: (context, index) => KpiCard(data: mockKpis[index]),
              );
            }),

            const SizedBox(height: 24),
            // Section Graphiques
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: Container(child: SalesLineChart(stats: getMockStats, spots: getMockSpots,))),
                    SizedBox(width: 20),
                    Expanded(flex: 1, child: Container(height: 350, child: MonthlyBarChart())),
                  ],
                );
              } else {
                return Column(
                  children: [
                    Container(child: SalesLineChart(stats: getMockStats, spots: getMockSpots,)),
                    SizedBox(height: 20),
                    Container(height: 300, child: MonthlyBarChart()),
                  ],
                );
              }
            }),

            SizedBox(height: 20),
            OrdersTable(orders: mockOrders), // Le tableau des commandes
          ],
        ),
      ),
    );
  }
}
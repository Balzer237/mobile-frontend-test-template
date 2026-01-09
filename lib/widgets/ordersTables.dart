import 'package:flutter/material.dart';
import 'package:uuuu/models/order.dart';
import 'package:uuuu/widgets/customProfil.dart';

class OrdersTable extends StatelessWidget {
  final List<Order> orders;

  const OrdersTable({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Orders", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(Colors.grey[50]),
                horizontalMargin: 12,

                columns: const [
                  DataColumn(label: Text('Customer')),
                  DataColumn(label: Text('Product')),
                  DataColumn(label: Text('User ID')),
                  DataColumn(label: Text('Ordered Placed')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Payment Status')),
                ],
                rows: orders.map((order) => DataRow(cells: [
                  // Cellule Client
                  DataCell(CustomProfil(
                    title: order.customer.name,
                    imageUrl: order.customer.avatarUrl,
                    isCircle: false,
                  )),
                  // Cellule Produit
                  DataCell(CustomProfil(
                    title: order.product.name,
                    imageUrl: order.product.imageUrl,
                    isCircle: false, // Carré pour le produit
                  )),
                  DataCell(Text(order.userId, style: const TextStyle(fontSize: 12))),
                  DataCell(Text(order.date, style: const TextStyle(fontSize: 12))),
                  DataCell(Text("\$${order.amount}", style: const TextStyle(fontWeight: FontWeight.bold))),
                  DataCell(_buildStatusChip(order.status)),
                ])).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, size: 14, color: Colors.green),
          SizedBox(width: 4),
          Text("Paid", style: TextStyle(color: Colors.green, fontSize: 12)),
        ],
      ),
    );
  }
}
// features/farmer/screens/orders_screen.dart
import 'package:flutter/material.dart';

class FarmerOrdersScreen extends StatelessWidget {
  final List<Map<String, dynamic>> orders = [
    {
      'id': 'ORD001',
      'product': 'আলু',
      'quantity': '১০ কেজি',
      'price': '₣ ২৫০',
      'retailer': 'করিম স্টোর',
      'status': 'confirmed',
      'date': '২০২৩-১২-১৫',
    },
    {
      'id': 'ORD002',
      'product': 'টমেটো',
      'quantity': '৫ কেজি',
      'price': '₣ ২৫০',
      'retailer': 'রহিম মার্কেট',
      'status': 'pending',
      'date': '২০২৩-১২-১৪',
    },
    {
      'id': 'ORD003',
      'product': 'পেঁয়াজ',
      'quantity': '৮ কেজি',
      'price': '₣ ৪৮০',
      'retailer': 'সালমান শপ',
      'status': 'delivered',
      'date': '২০২৩-১২-১০',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('আমার অর্ডারসমূহ'),
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return _buildOrderCard(order);
        },
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    Color statusColor;
    String statusText;

    switch (order['status']) {
      case 'confirmed':
        statusColor = Colors.blue;
        statusText = 'নিশ্চিতকৃত';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'বিচারাধীন';
        break;
      case 'delivered':
        statusColor = Colors.green;
        statusText = 'বিতরণকৃত';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'অজানা';
    }

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'অর্ডার #${order['id']}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Chip(
                  label: Text(
                    statusText,
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: statusColor,
                ),
              ],
            ),
            SizedBox(height: 8),
            Text('পণ্য: ${order['product']} (${order['quantity']})'),
            SizedBox(height: 4),
            Text('ক্রেতা: ${order['retailer']}'),
            SizedBox(height: 4),
            Text('মূল্য: ${order['price']}'),
            SizedBox(height: 4),
            Text('তারিখ: ${order['date']}'),
            SizedBox(height: 12),
            if (order['status'] == 'pending')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Confirm order
                      },
                      child: Text('গ্রহণ করুন'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Reject order
                      },
                      child: Text('প্রত্যাখ্যান'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
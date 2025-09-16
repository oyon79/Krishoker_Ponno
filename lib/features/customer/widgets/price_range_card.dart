// features/customer/widgets/price_range_card.dart
import 'package:flutter/material.dart';

class PriceRangeCard extends StatelessWidget {
  final String productName;
  final int minPrice;
  final int maxPrice;
  final String unit;
  final String imagePath;

  const PriceRangeCard({
    required this.productName,
    required this.minPrice,
    required this.maxPrice,
    required this.unit,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: 50,
              height: 50,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.image, size: 50);
              },
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '₣ $minPrice - $maxPrice / $unit',
                    style: TextStyle(fontSize: 16, color: Colors.green),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'অ্যাডমিন কর্তৃক অনুমোদিত',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.verified, color: Colors.green),
          ],
        ),
      ),
    );
  }
}
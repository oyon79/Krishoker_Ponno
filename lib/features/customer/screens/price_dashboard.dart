// features/customer/screens/price_dashboard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';
import '../widgets/price_range_card.dart';

class CustomerPriceDashboard extends StatelessWidget {
  // Mock data for price ranges (would come from API)
  final List<Map<String, dynamic>> products = [
    {
      'name': 'আলু',
      'minPrice': 20,
      'maxPrice': 30,
      'unit': 'কেজি',
      'image': 'assets/images/potato.png',
      'status': 'approved', // Admin approval status
    },
    {
      'name': 'টমেটো',
      'minPrice': 40,
      'maxPrice': 60,
      'unit': 'কেজি',
      'image': 'assets/images/tomato.png',
      'status': 'approved',
    },
    {
      'name': 'বেগুন',
      'minPrice': 30,
      'maxPrice': 50,
      'unit': 'কেজি',
      'image': 'assets/images/brinjal.png',
      'status': 'pending',
    },
    {
      'name': 'পেঁয়াজ',
      'minPrice': 50,
      'maxPrice': 70,
      'unit': 'কেজি',
      'image': 'assets/images/onion.png',
      'status': 'approved',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final approvedProducts = products.where((p) => p['status'] == 'approved').toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('পণ্যের দাম পরিসীমা'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              // Show filter options
            },
          ),
        ],
      ),
      body: approvedProducts.isEmpty
          ? Center(
        child: Text('কোন অনুমোদিত দাম তথ্য পাওয়া যায়নি'),
      )
          : ListView.builder(
        itemCount: approvedProducts.length,
        itemBuilder: (context, index) {
          final product = approvedProducts[index];
          return PriceRangeCard(
            productName: product['name'],
            minPrice: product['minPrice'],
            maxPrice: product['maxPrice'],
            unit: product['unit'],
            imagePath: product['image'],
          );
        },
      ),
      floatingActionButton: VoiceButton(
        onResult: (result) {
          // Handle voice search for products
          _handlePriceVoiceCommand(result, context);
        },
      ),
    );
  }

  void _handlePriceVoiceCommand(String command, BuildContext context) {
    if (command.contains('আলু')) {
      // Filter or search for potatoes
    } else if (command.contains('টমেটো')) {
      // Filter or search for tomatoes
    }
    // Add more voice commands as needed
  }
}
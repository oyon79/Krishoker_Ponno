// features/farmer/screens/product_listing.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';
import '../widgets/voice_listing.dart';

class ProductListingScreen extends StatefulWidget {
  @override
  _ProductListingScreenState createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  final List<Map<String, dynamic>> _products = [
    {
      'name': 'আলু',
      'price': '২০-৩০',
      'unit': 'কেজি',
      'quantity': '১০০',
      'status': 'approved',
    },
    {
      'name': 'টমেটো',
      'price': '৪০-৬০',
      'unit': 'কেজি',
      'quantity': '৫০',
      'status': 'pending',
    },
    {
      'name': 'পেঁয়াজ',
      'price': '৫০-৭০',
      'unit': 'কেজি',
      'quantity': '৭৫',
      'status': 'approved',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('পণ্য তালিকা'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              _showAddProductDialog();
            },
          ),
          VoiceButton(
            onResult: (result) {
              _handleVoiceCommand(result);
            },
          ),
        ],
      ),
      body: _products.isEmpty
          ? Center(
        child: Text('কোন পণ্য যোগ করা হয়নি'),
      )
          : ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return _buildProductCard(product);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => VoiceListingDialog(
              onProductAdded: (product) {
                setState(() {
                  _products.add(product);
                });
              },
            ),
          );
        },
        child: Icon(Icons.mic),
        tooltip: 'কণ্ঠস্বর দিয়ে পণ্য যোগ করুন',
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    Color statusColor;
    String statusText;

    switch (product['status']) {
      case 'approved':
        statusColor = Colors.green;
        statusText = 'অনুমোদিত';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'বিচারাধীন';
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusText = 'প্রত্যাখ্যাত';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'অজানা';
    }

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Icon(Icons.shopping_basket, size: 40, color: Colors.green),
        title: Text(
          product['name'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('দাম: ${product['price']} টাকা/${product['unit']}'),
            Text('পরিমাণ: ${product['quantity']} ${product['unit']}'),
            Chip(
              label: Text(
                statusText,
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
              backgroundColor: statusColor,
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.edit),
          onPressed: () {
            _showEditProductDialog(product);
          },
        ),
      ),
    );
  }

  void _showAddProductDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('নতুন পণ্য যোগ করুন'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'পণ্যের নাম'),
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'ন্যূনতম দাম'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'সর্বোচ্চ দাম'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'পরিমাণ'),
                  keyboardType: TextInputType.number,
                ),
                DropdownButtonFormField(
                  items: ['কেজি', 'গ্রাম', 'পিস'].map((unit) {
                    return DropdownMenuItem(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),
                  decoration: InputDecoration(labelText: 'একক'),
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('বাতিল'),
            ),
            ElevatedButton(
              onPressed: () {
                // Add product logic
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('পণ্য সফলভাবে যোগ করা হয়েছে')),
                );
              },
              child: Text('যোগ করুন'),
            ),
          ],
        );
      },
    );
  }

  void _showEditProductDialog(Map<String, dynamic> product) {
    // Similar to add dialog but pre-filled with product data
  }

  void _handleVoiceCommand(String command) {
    if (command.contains('যোগ') || command.contains('নতুন')) {
      _showAddProductDialog();
    }
  }
}
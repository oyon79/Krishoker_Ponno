// features/retailer/screens/retailer_dashboard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';
import '../widgets/voice_search.dart';

class RetailerDashboard extends StatefulWidget {
  @override
  _RetailerDashboardState createState() => _RetailerDashboardState();
}

class _RetailerDashboardState extends State<RetailerDashboard> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('খুচরা বিক্রেতা ড্যাশবোর্ড'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Navigate to notifications
            },
          ),
          VoiceButton(
            onResult: (result) {
              // Handle voice commands for retailer
              _handleRetailerVoiceCommand(result, context);
            },
          ),
        ],
      ),
      body: _getSelectedTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'হোম',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'পণ্য খুঁজুন',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'আমার অর্ডার',
          ),
        ],
      ),
      floatingActionButton: _selectedTab == 1
          ? FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => VoiceSearchDialog(),
          );
        },
        child: Icon(Icons.mic),
      )
          : null,
    );
  }

  Widget _getSelectedTab() {
    switch (_selectedTab) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildSearchTab();
      case 2:
        return _buildOrdersTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'স্বাগতম, খুচরা বিক্রেতা!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          // Quick stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard('সক্রিয় অর্ডার', '৫', Colors.blue),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('পূর্ণ অর্ডার', '১২', Colors.green),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('বাতিল অর্ডার', '২', Colors.red),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('মোট আয়', '₣ ৫,২০০', Colors.orange),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'সাম্প্রতিক কার্যক্রম',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.shopping_cart, color: Colors.green),
                  title: Text('নতুন অর্ডার: কৃষক রহিম'),
                  subtitle: Text('টমেটো ১০ কেজি, ₣ ৪০০'),
                  trailing: Text('১ ঘন্টা আগে'),
                ),
                ListTile(
                  leading: Icon(Icons.local_shipping, color: Colors.blue),
                  title: Text('ডেলিভারি চলছে'),
                  subtitle: Text('অর্ডার #১২৩৪, এজেন্ট করিম'),
                  trailing: Text('২ ঘন্টা আগে'),
                ),
                ListTile(
                  leading: Icon(Icons.thumb_up, color: Colors.green),
                  title: Text('অর্ডার সম্পন্ন হয়েছে'),
                  subtitle: Text('অর্ডার #১২৩৩, পেঁয়াজ ২০ কেজি'),
                  trailing: Text('৩ ঘন্টা আগে'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
            ),
            SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: 'পণ্য খুঁজুন',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                final products = [
                  {'name': 'টমেটো', 'price': '₣ ৪০-৬০', 'image': 'assets/images/tomato.png'},
                  {'name': 'আলু', 'price': '₣ ২০-৩০', 'image': 'assets/images/potato.png'},
                  {'name': 'পেঁয়াজ', 'price': '₣ ৫০-৭০', 'image': 'assets/images/onion.png'},
                  {'name': 'বেগুন', 'price': '₣ ৩০-৫০', 'image': 'assets/images/brinjal.png'},
                  {'name': 'মরিচ', 'price': '₣ ৮০-১০০', 'image': 'assets/images/chili.png'},
                  {'name': 'ধনে পাতা', 'price': '₣ ২০-৩০', 'image': 'assets/images/coriander.png'},
                ];

                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.asset(
                          products[index]['image']!,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.image, size: 50);
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              products[index]['name']!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(products[index]['price']!),
                            SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {
                                // Add to cart
                              },
                              child: Text('অর্ডার করুন'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(double.infinity, 30),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'আমার অর্ডার সমূহ',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                _buildOrderCard('অর্ডার #1234', 'টমেটো ১০ কেজি, পেঁয়াজ ৫ কেজি', '₣ ৬৫০', 'বিতরণ চলছে', Colors.blue),
                _buildOrderCard('অর্ডার #1233', 'আলু ২০ কেজি, বেগুন ১০ কেজি', '₣ ৯০০', 'সম্পন্ন', Colors.green),
                _buildOrderCard('অর্ডার #1232', 'মরিচ ৫ কেজি, ধনে পাতা ২ কেজি', '₣ ৫৫০', 'বাতিল', Colors.red),
                _buildOrderCard('অর্ডার #1231', 'পেঁয়াজ ১৫ কেজি', '₣ ৯০০', 'সম্পন্ন', Colors.green),
                _buildOrderCard('অর্ডার #1230', 'টমেটো ৮ কেজি, আলু ১০ কেজি', '₣ ৭২০', 'সম্পন্ন', Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(String orderId, String items, String price, String status, Color statusColor) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  orderId,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  status,
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(items),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                ElevatedButton(
                  onPressed: () {
                    // View order details
                  },
                  child: Text('বিস্তারিত'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleRetailerVoiceCommand(String command, BuildContext context) {
    if (command.contains('পণ্য') || command.contains('খুঁজুন')) {
      setState(() => _selectedTab = 1);
    } else if (command.contains('অর্ডার')) {
      setState(() => _selectedTab = 2);
    } else if (command.contains('হোম')) {
      setState(() => _selectedTab = 0);
    }
  }
}
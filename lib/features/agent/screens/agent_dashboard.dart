// features/agent/screens/agent_dashboard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class AgentDashboard extends StatefulWidget {
  @override
  _AgentDashboardState createState() => _AgentDashboardState();
}

class _AgentDashboardState extends State<AgentDashboard> {
  int _selectedTab = 0;
  List<Map<String, dynamic>> _tasks = [
    {
      'id': 'T001',
      'type': 'pickup',
      'farmer': 'রহিম মিয়া',
      'product': 'টমেটো',
      'quantity': '১০ কেজি',
      'address': 'মিরপুর, ঢাকা',
      'status': 'pending',
      'time': 'আজ, ১০:০০ AM',
    },
    {
      'id': 'T002',
      'type': 'delivery',
      'retailer': 'করিম স্টোর',
      'product': 'পেঁয়াজ',
      'quantity': '২০ কেজি',
      'address': 'উত্তরা, ঢাকা',
      'status': 'in_progress',
      'time': 'আজ, ১২:০০ PM',
    },
    {
      'id': 'T003',
      'type': 'pickup',
      'farmer': 'জামিল মিয়া',
      'product': 'আলু',
      'quantity': '১৫ কেজি',
      'address': 'সাভার, ঢাকা',
      'status': 'completed',
      'time': 'গতকাল',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('এজেন্ট ড্যাশবোর্ড'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Navigate to notifications
            },
          ),
          VoiceButton(
            onResult: (result) {
              _handleAgentVoiceCommand(result, context);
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
            icon: Icon(Icons.assignment),
            label: 'টাস্ক',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.track_changes),
            label: 'ট্র্যাকিং',
          ),
        ],
      ),
    );
  }

  Widget _getSelectedTab() {
    switch (_selectedTab) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildTasksTab();
      case 2:
        return _buildTrackingTab();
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
            'স্বাগতম, এজেন্ট!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('মোট টাস্ক', '১২', Colors.blue),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('সম্পন্ন', '৮', Colors.green),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('বাকি', '৪', Colors.orange),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('আজকের', '২', Colors.purple),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'সাম্প্রতিক টাস্ক',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return _buildTaskCard(task);
              },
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

  Widget _buildTaskCard(Map<String, dynamic> task) {
    Color statusColor;
    switch (task['status']) {
      case 'pending':
        statusColor = Colors.orange;
        break;
      case 'in_progress':
        statusColor = Colors.blue;
        break;
      case 'completed':
        statusColor = Colors.green;
        break;
      default:
        statusColor = Colors.grey;
    }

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
                  'টাস্ক #${task['id']}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  task['status'] == 'pending'
                      ? 'বিচারাধীন'
                      : task['status'] == 'in_progress'
                      ? 'চলছে'
                      : 'সম্পন্ন',
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text('ধরন: ${task['type'] == 'pickup' ? 'পিকআপ' : 'ডেলিভারি'}'),
            SizedBox(height: 4),
            Text('পণ্য: ${task['product']} (${task['quantity']})'),
            SizedBox(height: 4),
            Text('ঠিকানা: ${task['address']}'),
            SizedBox(height: 4),
            Text('সময়: ${task['time']}'),
            SizedBox(height: 8),
            if (task['status'] == 'pending' || task['status'] == 'in_progress')
              ElevatedButton(
                onPressed: () {
                  // Update task status
                },
                child: Text(task['status'] == 'pending' ? 'শুরু করুন' : 'সম্পন্ন করুন'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 30),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'সকল টাস্ক',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return _buildTaskCard(task);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'লাইভ ট্র্যাকিং',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Container(
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text('মানচিত্র দৃশ্য এখানে প্রদর্শিত হবে'),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'বর্তমান ডেলিভারি:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          ListTile(
            leading: Icon(Icons.local_shipping),
            title: Text('টাস্ক #2: করিম স্টোর'),
            subtitle: Text('পেঁয়াজ ২০ কেজি, উত্তরা, ঢাকা'),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Start live tracking
            },
            child: Text('ট্র্যাকিং শুরু করুন'),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAgentVoiceCommand(String command, BuildContext context) {
    if (command.contains('টাস্ক')) {
      setState(() => _selectedTab = 1);
    } else if (command.contains('ট্র্যাকিং')) {
      setState(() => _selectedTab = 2);
    } else if (command.contains('হোম')) {
      setState(() => _selectedTab = 0);
    }
  }
}
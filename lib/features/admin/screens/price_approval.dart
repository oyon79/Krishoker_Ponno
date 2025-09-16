// features/admin/screens/price_approval.dart
import 'package:flutter/material.dart';

class PriceApprovalScreen extends StatefulWidget {
  @override
  _PriceApprovalScreenState createState() => _PriceApprovalScreenState();
}

class _PriceApprovalScreenState extends State<PriceApprovalScreen> {
  final List<Map<String, dynamic>> _priceProposals = [
    {
      'product': 'আলু',
      'minPrice': 20,
      'maxPrice': 30,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
      'submissionDate': '২০২৩-১২-১৫',
      'status': 'pending',
    },
    {
      'product': 'টমেটো',
      'minPrice': 40,
      'maxPrice': 60,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
      'submissionDate': '২০২৩-১২-১৪',
      'status': 'pending',
    },
    {
      'product': 'পেঁয়াজ',
      'minPrice': 50,
      'maxPrice': 70,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
      'submissionDate': '২০২৩-১২-১৩',
      'status': 'approved',
    },
    {
      'product': 'বেগুন',
      'minPrice': 30,
      'maxPrice': 50,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
      'submissionDate': '২০২৩-১২-১২',
      'status': 'rejected',
    },
  ];

  String _filterStatus = 'pending';

  @override
  Widget build(BuildContext context) {
    final filteredProposals = _priceProposals
        .where((proposal) => proposal['status'] == _filterStatus)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('দাম অনুমোদন'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField(
                    value: _filterStatus,
                    items: [
                      DropdownMenuItem(value: 'pending', child: Text('বিচারাধীন')),
                      DropdownMenuItem(value: 'approved', child: Text('অনুমোদিত')),
                      DropdownMenuItem(value: 'rejected', child: Text('প্রত্যাখ্যাত')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _filterStatus = value.toString();
                      });
                    },
                    decoration: InputDecoration(
                      labelText: 'ফিল্টার',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredProposals.isEmpty
                ? Center(
              child: Text('কোন প্রস্তাব পাওয়া যায়নি'),
            )
                : ListView.builder(
              itemCount: filteredProposals.length,
              itemBuilder: (context, index) {
                final proposal = filteredProposals[index];
                return _buildProposalCard(proposal);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProposalCard(Map<String, dynamic> proposal) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              proposal['product'],
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 8),
            Text(
              'দাম: ${proposal['minPrice']} - ${proposal['maxPrice']} টাকা/${proposal['unit']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 4),
            Text('জমা দিয়েছেন: ${proposal['submittedBy']}'),
            SizedBox(height: 4),
            Text('জমার তারিখ: ${proposal['submissionDate']}'),
            SizedBox(height: 12),
            if (proposal['status'] == 'pending')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _updateProposalStatus(proposal, 'approved');
                      },
                      child: Text('অনুমোদন'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _updateProposalStatus(proposal, 'rejected');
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

  void _updateProposalStatus(Map<String, dynamic> proposal, String status) {
    setState(() {
      proposal['status'] = status;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('দাম প্রস্তাবের অবস্থা আপডেট করা হয়েছে')),
    );
  }
}
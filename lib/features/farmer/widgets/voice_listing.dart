// features/farmer/widgets/voice_listing.dart
import 'package:flutter/material.dart';
import '../../../core/utils/voice_utils.dart';

class VoiceListingDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onProductAdded;

  const VoiceListingDialog({required this.onProductAdded});

  @override
  _VoiceListingDialogState createState() => _VoiceListingDialogState();
}

class _VoiceListingDialogState extends State<VoiceListingDialog> {
  String _recognizedText = '';
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    VoiceUtils.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'কণ্ঠস্বর দিয়ে পণ্য যোগ করুন',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Icon(
              _isListening ? Icons.mic : Icons.mic_none,
              size: 40,
              color: _isListening ? Colors.red : Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              _isListening ? 'শুনছি... উদাহরণ: "আলু বিশ থেকে ত্রিশ টাকা কেজি"' : 'মাইক্রোফোনে ট্যাপ করে কথা বলুন',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _recognizedText.isNotEmpty ? _recognizedText : 'কথা বলুন...',
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (_isListening) {
                      VoiceUtils.stopListening();
                      setState(() => _isListening = false);
                    } else {
                      VoiceUtils.startListening((result) {
                        setState(() => _recognizedText = result);
                      });
                      setState(() => _isListening = true);
                    }
                  },
                  child: Text(_isListening ? 'বন্ধ করুন' : 'কথা বলুন'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_recognizedText.isNotEmpty) {
                      final product = _parseProductFromVoice(_recognizedText);
                      widget.onProductAdded(product);
                      Navigator.pop(context);
                    }
                  },
                  child: Text('যোগ করুন'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _parseProductFromVoice(String text) {
    // Simple voice parsing logic (in a real app, you'd use more advanced NLP)
    String name = 'পণ্য';
    String minPrice = '২০';
    String maxPrice = '৩০';
    String unit = 'কেজি';
    String quantity = '১০০';

    if (text.contains('আলু')) name = 'আলু';
    if (text.contains('টমেটো')) name = 'টমেটো';
    if (text.contains('পেঁয়াজ')) name = 'পেঁয়াজ';

    // Extract prices (simplified)
    final priceRegex = RegExp(r'(\d+)\s*টাকা');
    final prices = priceRegex.allMatches(text).map((m) => m.group(1)).toList();
    if (prices.length >= 2) {
      minPrice = prices[0]!;
      maxPrice = prices[1]!;
    }

    return {
      'name': name,
      'price': '$minPrice-$maxPrice',
      'unit': unit,
      'quantity': quantity,
      'status': 'pending',
    };
  }

  @override
  void dispose() {
    if (_isListening) {
      VoiceUtils.stopListening();
    }
    super.dispose();
  }
}
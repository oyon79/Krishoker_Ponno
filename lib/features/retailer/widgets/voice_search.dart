// features/retailer/widgets/voice_search.dart
import 'package:flutter/material.dart';
import '../../../core/utils/voice_utils.dart';

class VoiceSearchDialog extends StatefulWidget {
  @override
  _VoiceSearchDialogState createState() => _VoiceSearchDialogState();
}

class _VoiceSearchDialogState extends State<VoiceSearchDialog> {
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
              'কণ্ঠস্বর অনুসন্ধান',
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
              _isListening ? 'শুনছি...' : 'মাইক্রোফোনে ট্যাপ করে কথা বলুন',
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
                    Navigator.pop(context, _recognizedText);
                  },
                  child: Text('অনুসন্ধান'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    if (_isListening) {
      VoiceUtils.stopListening();
    }
    super.dispose();
  }
}
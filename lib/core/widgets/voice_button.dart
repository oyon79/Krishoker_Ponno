// core/widgets/voice_button.dart
import 'package:flutter/material.dart';
import '../utils/voice_utils.dart';

class VoiceButton extends StatefulWidget {
  final Function(String) onResult;

  VoiceButton({required this.onResult});

  @override
  _VoiceButtonState createState() => _VoiceButtonState();
}

class _VoiceButtonState extends State<VoiceButton> {
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    VoiceUtils.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: _isListening
          ? Icon(Icons.mic, color: Colors.red)
          : Icon(Icons.mic_none),
      onPressed: () async {
        if (_isListening) {
          VoiceUtils.stopListening();
          setState(() => _isListening = false);
        } else {
          VoiceUtils.startListening((result) {
            widget.onResult(result);
          });
          setState(() => _isListening = true);

          // Auto stop after 10 seconds
          Future.delayed(Duration(seconds: 10), () {
            if (_isListening) {
              VoiceUtils.stopListening();
              setState(() => _isListening = false);
            }
          });
        }
      },
    );
  }
}
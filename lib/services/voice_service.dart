// services/voice_service.dart
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceService {
  static final stt.SpeechToText _speech = stt.SpeechToText();
  static bool _isInitialized = false;
  static String _lastError = '';

  static Future<bool> initialize() async {
    if (!_isInitialized) {
      _isInitialized = await _speech.initialize(
        onError: (error) => _lastError = error.errorMsg,
        onStatus: (status) => print('Status: $status'),
      );
    }
    return _isInitialized;
  }

  static void startListening(
      Function(String) onResult, {
        Function(String)? onError,
        Function(String)? onStatus,
      }) {
    _speech.listen(
      onResult: (value) {
        if (value.finalResult) {
          onResult(value.recognizedWords);
        }
      },
      listenFor: Duration(seconds: 30),
      pauseFor: Duration(seconds: 5),
      localeId: 'bn_BD',
      cancelOnError: true,
      partialResults: true,
      onSoundLevelChange: (level) => print('Sound level: $level'),
      listenMode: stt.ListenMode.confirmation,
    );
  }

  static void stopListening() {
    _speech.stop();
  }

  static bool get isListening => _speech.isListening;

  static String get lastError => _lastError;

  static void clearError() {
    _lastError = '';
  }

  static Future<void> changeLanguage(String languageCode) async {
    // Implement language change if needed
  }
}
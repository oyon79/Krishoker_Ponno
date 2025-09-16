// core/utils/voice_utils.dart (updated)
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

class VoiceUtils {
  static final stt.SpeechToText speech = stt.SpeechToText();
  static final FlutterTts tts = FlutterTts();
  static bool _isSpeechInitialized = false;
  static bool _isTtsInitialized = false;
  static String _lastError = '';
  static bool _isCurrentlySpeaking = false;

  static Future<bool> initialize() async {
    if (!_isSpeechInitialized) {
      _isSpeechInitialized = await speech.initialize(
        onError: (errorNotification) {
          _lastError = errorNotification.errorMsg;
          print('Speech recognition error: $_lastError');
        },
        onStatus: (status) {
          print('Speech recognition status: $status');
        },
      );
    }

    if (!_isTtsInitialized) {
      try {
        await tts.setLanguage("bn-BD");

        // Set up TTS completion handler to track speaking status
        tts.setCompletionHandler(() {
          _isCurrentlySpeaking = false;
        });

        tts.setErrorHandler((message) {
          _isCurrentlySpeaking = false;
          _lastError = message;
        });

        _isTtsInitialized = true;
      } catch (e) {
        print("Bangla TTS not available, using default");
        _isTtsInitialized = true;
      }
    }

    return _isSpeechInitialized && _isTtsInitialized;
  }

  static void startListening(Function(String) onResult) {
    _lastError = ''; // Clear previous errors
    speech.listen(
      onResult: (value) {
        if (value.finalResult) {
          onResult(value.recognizedWords);
        }
      },
      listenFor: Duration(seconds: 30),
      pauseFor: Duration(seconds: 5),
      localeId: 'bn_BD', // Bangla language
      cancelOnError: true,
      partialResults: true,
    );
  }

  static void stopListening() {
    speech.stop();
  }

  static Future<void> speak(String text) async {
    _isCurrentlySpeaking = true;
    await tts.speak(text);
  }

  static Future<void> stopSpeaking() async {
    _isCurrentlySpeaking = false;
    await tts.stop();
  }

  static bool get isListening => speech.isListening;

  static bool get isSpeaking => _isCurrentlySpeaking;

  static String get lastError => _lastError;

  static void clearError() {
    _lastError = '';
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Temporary direct Gemini client for local development.
///
/// The API key is no longer bundled in the app. Pass it at build/run time:
///   flutter run --dart-define=GEMINI_API_KEY=your_key
///
/// Any key compiled into a client app can be extracted, so production builds
/// should call a server-side function that holds the key instead.
class GeminiService {
  // Gemini 1.0/1.5/2.0 models (including `gemini-pro`) are retired.
  static const String model = 'gemini-2.5-flash';
  static const String _apiKey = String.fromEnvironment('GEMINI_API_KEY');

  final http.Client _client;

  GeminiService({http.Client? client}) : _client = client ?? http.Client();

  bool get isConfigured => _apiKey.isNotEmpty;

  Future<String> generateResponse(String prompt) async {
    if (!isConfigured) {
      throw StateError(
        'Gemini API key is not set. Run with --dart-define=GEMINI_API_KEY=...',
      );
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
    );

    final response = await _client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': _apiKey,
      },
      body: json.encode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ],
        "generationConfig": {
          "temperature": 0.9,
          "maxOutputTokens": 2048,
        },
        "safetySettings": [
          {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_MEDIUM_AND_ABOVE"},
          {"category": "HARM_CATEGORY_HATE_SPEECH", "threshold": "BLOCK_MEDIUM_AND_ABOVE"},
          {"category": "HARM_CATEGORY_SEXUALLY_EXPLICIT", "threshold": "BLOCK_MEDIUM_AND_ABOVE"},
          {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_MEDIUM_AND_ABOVE"},
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to generate response: ${response.statusCode}');
    }

    final jsonResponse = json.decode(response.body);
    final text = jsonResponse['candidates']?[0]?['content']?['parts']?[0]?['text'];
    if (text is! String || text.isEmpty) {
      throw Exception('AI response was empty or malformed.');
    }
    return text;
  }
}

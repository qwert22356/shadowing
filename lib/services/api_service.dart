import 'dart:convert';
import 'package:http/http.dart' as http;

class TranscriptionResult {
  final List<SentenceData> sentences;

  TranscriptionResult({required this.sentences});

  factory TranscriptionResult.fromJson(Map<String, dynamic> json) {
    return TranscriptionResult(
      sentences: (json['sentences'] as List)
          .map((s) => SentenceData.fromJson(s))
          .toList(),
    );
  }
}

class SentenceData {
  final String text;
  final double start;
  final double end;

  SentenceData({
    required this.text,
    required this.start,
    required this.end,
  });

  factory SentenceData.fromJson(Map<String, dynamic> json) {
    return SentenceData(
      text: json['text'],
      start: (json['start'] as num).toDouble(),
      end: (json['end'] as num).toDouble(),
    );
  }
}

class ApiService {
  static const String _baseUrl =
      'https://shadowing-trainer-worker.unazhang0427.workers.dev';

  Future<TranscriptionResult> transcribeUrl(String audioUrl) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/transcribe_url'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'audio_url': audioUrl}),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return TranscriptionResult.fromJson(json);
    } else {
      throw Exception('Failed to transcribe audio: ${response.statusCode}');
    }
  }
}


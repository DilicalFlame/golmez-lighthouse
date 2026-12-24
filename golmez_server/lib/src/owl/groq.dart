import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

const judgeModel = 'openai/gpt-oss-120b';
// Groq allows the safeguard model only 3 requests a minute on this plan, too few
// for one table. This one gives the same answers on our sample lines.
const guardModel = 'openai/gpt-oss-20b';

/// Not the judge's model: each model has its own small daily allowance, and the
/// owl must not lose his to the word check.
const guardFallback = 'qwen/qwen3.8-27b';

/// The one door to the language model. Only the server holds the key.
class Groq {
  static final _http = HttpClient()
    ..connectionTimeout = const Duration(seconds: 5);

  /// Tests stay off the network unless GOLMEZ_LIVE is set.
  static String? get _key {
    if (Serverpod.instance.runMode == ServerpodRunMode.test &&
        Platform.environment['GOLMEZ_LIVE'] == null) {
      return null;
    }
    final k = Serverpod.instance.getPassword('groqApiKey');
    return k == null || k.isEmpty || k.startsWith('PASTE') ? null : k;
  }

  static bool get available => _key != null;

  /// Asks for one JSON object that fits [schema].
  static Future<Map<String, dynamic>> json({
    required String system,
    required String user,
    required Map<String, dynamic> schema,
    String model = judgeModel,
    double temperature = 0.3,
    Duration timeout = const Duration(seconds: 25),
  }) {
    Future<Map<String, dynamic>> ask() async {
      final req = await _http.postUrl(
        Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
      );
      req.headers
        ..contentType = ContentType.json
        ..set('Authorization', 'Bearer $_key');
      req.add(
        utf8.encode(
          jsonEncode({
            'model': model,
            'temperature': temperature,
            'reasoning_effort': 'low',
            'max_completion_tokens': 2000,
            'messages': [
              {'role': 'system', 'content': system},
              {'role': 'user', 'content': user},
            ],
            'response_format': {
              'type': 'json_schema',
              'json_schema': {
                'name': 'answer',
                'strict': true,
                'schema': schema,
              },
            },
          }),
        ),
      );
      final res = await req.close();
      final body = await utf8.decodeStream(res);
      if (res.statusCode != 200) {
        throw HttpException('Groq answered ${res.statusCode}: $body');
      }
      final content =
          (jsonDecode(body) as Map)['choices'][0]['message']['content'];
      return jsonDecode(content as String) as Map<String, dynamic>;
    }

    return ask().timeout(timeout);
  }

  static Map<String, dynamic> object(Map<String, dynamic> properties) => {
    'type': 'object',
    'properties': properties,
    'required': properties.keys.toList(),
    'additionalProperties': false,
  };

  static const string = {'type': 'string'};
  static const integer = {'type': 'integer'};
}

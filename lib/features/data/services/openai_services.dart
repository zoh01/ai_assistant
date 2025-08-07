import 'dart:convert';

import 'package:ai_assistance/features/data/api_key.dart';
import 'package:http/http.dart' as http;

class OpenAIService {
  Future<String> isArtPrompAPI(String prompt) async {
    try {
      final res = await http.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $openAIAPIKey',
        },
        body: jsonEncode({
          "model": 'gpt-4.1',
          "message": [
            {
              'role': 'user',
              'content':
                  'Does this content want to generate an AI Picture, Image, Art or Anything Similar? $prompt . Simply answer with a yes or no.',
            },
          ],
        }),
      );
      print(res.body);
      if (res.statusCode == 200) {
        print('Zoh');
      }
      return 'AI';
    } catch (e) {
      return e.toString();
    }
  }

  Future<String> chatGPTAPI(String prompt) async {
    return 'CHATGPT';
  }

  Future<String> dallEAPI(String prompt) async {
    return 'DALL-E';
  }
}

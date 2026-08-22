import 'package:dart_openai/dart_openai.dart';
import 'package:flutter/material.dart' show debugPrint;

class ApiSettings {
  final String apiUrl;
  final String apiKey;
  final String modelId;
  bool connected;

  ApiSettings({
    required this.apiUrl,
    required this.apiKey,
    required this.modelId,
    required this.connected,
  });

  ({String apiUrl, String apiKey, String modelId, bool connected}) getCurrentSettings(){
      return (apiUrl: apiUrl, apiKey: apiKey, modelId: modelId, connected: connected);
  }
  
  Future<bool> connect() async{
    OpenAI.baseUrl = apiUrl;
    OpenAI.apiKey = apiKey;
    try{
      if(apiUrl == "https://api.deepseek.com"){
        await OpenAI.instance.model.list();
        connected = true;
        return true;
      }
      else{
        await OpenAI.instance.chat.create(
          model: modelId, 
          maxTokens: 1,
          messages: [
            OpenAIChatCompletionChoiceMessageModel(
              content: [
                OpenAIChatCompletionChoiceMessageContentItemModel.text("ping"),
              ],
              role: OpenAIChatMessageRole.user,
            ),
          ],
        );
        print("Connection validated successfully!");
        connected = true;
        return true;
      }
    }
    catch (e) {
      debugPrint("Error on connecting to '$apiUrl'. $e");
      connected = false;
      return false;
    }
  }
}
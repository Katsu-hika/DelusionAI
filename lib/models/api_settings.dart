import 'package:chatia_proj/core/openrouter.dart';
import 'package:dart_openai/dart_openai.dart';
import 'package:flutter/material.dart' show debugPrint;

class ApiSettings {
  final String apiUrl;
  final String apiKey;
  final String modelId;
  final String? provider;
  bool connected;

  ApiSettings({
    required this.apiUrl,
    required this.apiKey,
    required this.modelId,
    required this.connected,
    this.provider,
  });

  ({String apiUrl, String apiKey, String modelId, bool connected}) getCurrentSettings(){
      return (apiUrl: apiUrl, apiKey: apiKey, modelId: modelId, connected: connected);
  }
  
  Future<bool> connect() async{
    OpenAI.baseUrl = apiUrl;
    OpenAI.apiKey = apiKey;
    try{
      final Map<String, dynamic> extraParams = <String, dynamic>{};
      if (isOpenRouterApiUrl(apiUrl)) {
        final Map<String, dynamic>? routing = openRouterProviderRouting(provider);
        if (routing != null) {
          extraParams["provider"] = routing;
        }
      }
      if(apiUrl == "https://api.deepseek.com"){
        await OpenAI.instance.model.list();
        connected = true;
        return true;
      }
      else{
        await OpenAI.instance.chat.create(
          model: modelId, 
          maxTokens: 1,
          extraParams: extraParams.isEmpty ? null : extraParams,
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
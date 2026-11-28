import "dart:convert";
import "dart:io";

/// Base URL used by the OpenRouter OpenAI-compatible API.
const String openRouterApiUrl = "https://openrouter.ai/api";

bool isOpenRouterApiUrl(String? apiUrl) {
  return apiUrl != null && apiUrl.toLowerCase().contains("openrouter");
}

/// Provider routing payload for an OpenRouter chat request.
/// Empty or null means Auto: OpenRouter chooses any available provider.
Map<String, dynamic>? openRouterProviderRouting(String? provider) {
  if (provider == null || provider.trim().isEmpty) {
    return null;
  }
  return {
    "only": [provider.trim()],
    "allow_fallbacks": false,
  };
}

class OpenRouterModel {
  final String id;
  final String name;
  final String? description;
  final int? contextLength;

  const OpenRouterModel({
    required this.id,
    required this.name,
    this.description,
    this.contextLength,
  });
}

class OpenRouterProvider {
  final String slug;
  final String name;
  final int? contextLength;

  const OpenRouterProvider({
    required this.slug,
    required this.name,
    this.contextLength,
  });
}

class OpenRouterApi {
  static Future<List<OpenRouterModel>> fetchModels({String? apiKey}) async {
    final Map<String, dynamic> json = await _getJson(
      Uri.parse("https://openrouter.ai/api/v1/models"),
      apiKey,
    );
    final List<dynamic> data = json["data"] as List<dynamic>? ?? const <dynamic>[];
    final List<OpenRouterModel> models = data
        .whereType<Map<String, dynamic>>()
        .map((item) => OpenRouterModel(
              id: item["id"] as String? ?? "",
              name: item["name"] as String? ?? item["id"] as String? ?? "",
              description: item["description"] as String?,
              contextLength: _toInt(item["context_length"]),
            ))
        .where((model) => model.id.isNotEmpty)
        .toList();
    models.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return models;
  }

  static Future<List<OpenRouterProvider>> fetchProviders(
    String modelId, {
    String? apiKey,
  }) async {
    final Map<String, dynamic> json = await _getJson(
      Uri.parse("https://openrouter.ai/api/v1/models/$modelId/endpoints"),
      apiKey,
    );
    final dynamic data = json["data"];
    final List<dynamic> endpoints = data is Map<String, dynamic>
        ? (data["endpoints"] as List<dynamic>? ?? const <dynamic>[])
        : const <dynamic>[];
    final Map<String, OpenRouterProvider> providers = <String, OpenRouterProvider>{};
    for (final endpoint in endpoints.whereType<Map<String, dynamic>>()) {
      final String slug = endpoint["tag"] as String? ?? "";
      if (slug.isEmpty) continue;
      providers[slug] = OpenRouterProvider(
        slug: slug,
        name: endpoint["provider_name"] as String? ?? slug,
        contextLength: _toInt(endpoint["context_length"]),
      );
    }
    final List<OpenRouterProvider> result = providers.values.toList();
    result.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return result;
  }

  static Future<Map<String, dynamic>> _getJson(Uri uri, String? apiKey) async {
    final HttpClient client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 20);
    try {
      final HttpClientRequest request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.acceptHeader, "application/json");
      if (apiKey != null && apiKey.trim().isNotEmpty) {
        request.headers.set(
          HttpHeaders.authorizationHeader,
          "Bearer ${apiKey.trim()}",
        );
      }
      final HttpClientResponse response = await request.close();
      final String body = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          "OpenRouter request failed (${response.statusCode}). ${body.trim()}",
        );
      }
      final dynamic decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      throw Exception("Unexpected OpenRouter response.");
    } finally {
      client.close(force: true);
    }
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? "");
  }
}

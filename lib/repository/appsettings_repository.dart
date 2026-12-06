import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/presets.dart';
import 'package:chatia_proj/models/api_settings.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show Color;
import 'package:flutter/material.dart' show debugPrint;

class AppsettingsRepository {
  final AppDatabase db = database;
  

  /// Sets the default persona
  Future<void> setDefaultPersona(int personaId) async {
    try {
      await db
        .into(db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            id: const Value(1),
            defaultPersonaId: Value(personaId),
          ),
        );
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Get the id of the default persona
  Future<int?> getDefaultPersona() async {
    try {
      final query = (db.selectOnly(db.appSettings)
        ..addColumns([db.appSettings.defaultPersonaId]));
      final result = await query.getSingleOrNull();
      final personaId = result?.read(db.appSettings.defaultPersonaId);
      if (personaId != null) {
        return personaId;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Watches the id of the default persona
  Stream<int?> watchDefaultPersonaId() {
  return (db.select(db.appSettings)
        ..limit(1)) // Garante que estamos olhando apenas para a única linha existente
      .map((row) => row.defaultPersonaId) // Transforma o fluxo da linha no fluxo da coluna
      .watchSingleOrNull(); // Retorna null se a tabela estiver vazia, ou o valor se existir
  }

  
  /// Delete the app settings (factory reset)
  Future cleanSettings() async {
    try {
      await (db.delete(db.appSettings)..where((s) => s.id.equals(1))).go();
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Save API connection.
  ///
  /// Always updates the "last used" columns (apiUrl, apiKey, modelId) and,
  /// when the profile-specific arguments are provided, also updates the
  /// matching profile columns (deepseek, openrouter or custom). Profile columns
  /// that are not provided are left unchanged.
  Future<void> saveAPIConnection(
    String apiUrl,
    String apiKey,
    String modelId, {
    String? deepseekApiKey,
    String? deepseekModelId,
    String? openrouterApiKey,
    String? openrouterModelId,
    String? openrouterProvider,
    String? customApiUrl,
    String? customApiKey,
    String? customModelId,
  }) async {
    try {
      await (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(
        AppSettingsCompanion(
          apiUrl: Value(apiUrl),
          apiKey: Value(apiKey),
          modelId: Value(modelId),
          deepseekApiKey: deepseekApiKey == null ? const Value.absent() : Value(deepseekApiKey),
          deepseekModelId: deepseekModelId == null ? const Value.absent() : Value(deepseekModelId),
          openrouterApiKey: openrouterApiKey == null ? const Value.absent() : Value(openrouterApiKey),
          openrouterModelId: openrouterModelId == null ? const Value.absent() : Value(openrouterModelId),
          openrouterProvider: openrouterProvider == null ? const Value.absent() : Value(openrouterProvider),
          customApiUrl: customApiUrl == null ? const Value.absent() : Value(customApiUrl),
          customApiKey: customApiKey == null ? const Value.absent() : Value(customApiKey),
          customModelId: customModelId == null ? const Value.absent() : Value(customModelId),
        )
      );
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Gets the API connection
  Future<ApiSettings> getAPIConnection() async{
    try {
      final query = (db.selectOnly(db.appSettings)
        ..addColumns([
          db.appSettings.apiUrl,
          db.appSettings.apiKey,
          db.appSettings.modelId,
        ]));
      final result = await query.getSingleOrNull();
      final apiSettings = ApiSettings(
        apiUrl: result?.read(db.appSettings.apiUrl) ?? '',
        apiKey: result?.read(db.appSettings.apiKey) ?? '',
        modelId: result?.read(db.appSettings.modelId) ?? '',
        connected: false
      );
      return apiSettings;
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Save presets
  Future<bool> savePresets(Presets presets) async{
    try{
      await (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(
        AppSettingsCompanion(
          maxTokens: Value(presets.maxResponseLength),
          temperature: Value(presets.temperature),
          frequencyPenalty: Value(presets.frequencyPenalty),
          presencePenalty: Value(presets.presencePenalty),
          topK: Value(presets.topK),
          topP: Value(presets.topP),
          repetitionPenalty: Value(presets.repetitionPenalty),
          minP: Value(presets.minP),
          topA: Value(presets.topA),
          mainPrompt: Value(presets.mainPrompt),
          reasoning: Value(presets.requestModelReasoning),
        )
      );
      return true;
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Get presets
  Future<Presets> getPresets() async{
    try{
      final query = (db.selectOnly(db.appSettings)
      ..addColumns([
        db.appSettings.maxTokens,
        db.appSettings.temperature,
        db.appSettings.frequencyPenalty,
        db.appSettings.presencePenalty,
        db.appSettings.topK,
        db.appSettings.topP,
        db.appSettings.repetitionPenalty,
        db.appSettings.minP,
        db.appSettings.topA,
        db.appSettings.mainPrompt,
        db.appSettings.reasoning,
      ]));
      final result = await query.getSingle();
        final presets = Presets(
          maxResponseLength: result.read(db.appSettings.maxTokens) ?? 1024,
          temperature: result.read(db.appSettings.temperature) ?? 1.00,
          frequencyPenalty: result.read(db.appSettings.frequencyPenalty) ?? 0.00,
          presencePenalty: result.read(db.appSettings.presencePenalty) ?? 0.00,
          topK: result.read(db.appSettings.topK) ?? 40,
          topP: result.read(db.appSettings.topP) ?? 0.95,
          repetitionPenalty: result.read(db.appSettings.repetitionPenalty) ?? 1.10,
          minP: result.read(db.appSettings.minP) ?? 0.050,
          topA: result.read(db.appSettings.topA) ?? 0.000,
          mainPrompt: result.read(db.appSettings.mainPrompt) ?? "",
          requestModelReasoning: result.read(db.appSettings.reasoning) ?? false,
          reasoningEffort: 'Auto',
        );
        return presets;
    } catch (e){
      throw Exception("Database communication error: $e");
    }
  }

  /// Get all app settings
  Future<AppSetting?> getAppSettings() async{
    return (db.select(db.appSettings)..where((s) => s.id.equals(1))).getSingleOrNull();
  }

  /// Watch all app settings
  Stream<AppSetting?> watchAppSettings(){
    return (db.select(db.appSettings)..where((s) => s.id.equals(1))).watchSingleOrNull();
  }

  /// debug print all settings
  Future debugAllSettings() async{
    // Executa o SQL bruto
    final query = await db.customSelect('SELECT * FROM app_settings;').get();
    for(var appsetting in query){
      debugPrint("${appsetting.data}");
    }
  }

  /// delete app settings
  Future deleteAppSettings() async{
    /// Deleta o app settings.
    return (db.delete(db.appSettings)..where((s) => s.id.equals(1))).go();
  }

  /// create app settings
  Future<int> createAppSettings() async{
    final int id = await db
          .into(db.appSettings)
          .insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              id: const Value(1),
            ),
          );
    return id;
  }

  /// FUNÇÃO PARA PEGAR A COR DO BANCO
  /// O Drift já te devolve o objeto convertido para [Color]
  Future<Color?> getElementColor() async {
    final settings = await (db.select(db.appSettings)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();

    // appSettings.chatShieldColor já é do tipo Color? (e não int!)
    return settings?.chatShieldColor;
  }

  /// PEGAR A COR EM TEMPO REAL (STREAM)
  /// Excelente para fazer a UI do Flutter atualizar assim que o usuário mudar a cor
  Stream<Color?> watchElementColor() {
    return (db.select(db.appSettings)
          ..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .map((settings) => settings?.chatShieldColor);
  }

  Future<void> saveChatStyle(Color? shieldColor, Color? baseTextColor, Color? quoteTextColor, Color? asteriskTextColor, Color? chatCharacterNameColor, Color? chatPersonaNameColor, double? fontSize) async{
    /// Salva todas as cores personalizadas do chat
    await (db.update(db.appSettings)
      ..where((t) => t.id.equals(1)))
      .write(
        AppSettingsCompanion(
          chatShieldColor: Value(shieldColor),
          chatBaseTextColor: Value(baseTextColor),
          chatQuoteTextColor: Value(quoteTextColor),
          chatAsteriskTextColor: Value(asteriskTextColor),
          chatCharacterNameColor: Value(chatCharacterNameColor),
          chatPersonaNameColor: Value(chatPersonaNameColor),
          chatFontSize: Value(fontSize),
        ),
      );
  }

  /// Saves only the chat text style (base/quote/asterisk colors and font
  /// size), leaving the other chat style columns (shield, names) untouched.
  Future<void> saveChatTextStyle(Color? baseTextColor, Color? quoteTextColor, Color? asteriskTextColor, double? fontSize) async{
    await (db.update(db.appSettings)
      ..where((t) => t.id.equals(1)))
      .write(
        AppSettingsCompanion(
          chatBaseTextColor: Value(baseTextColor),
          chatQuoteTextColor: Value(quoteTextColor),
          chatAsteriskTextColor: Value(asteriskTextColor),
          chatFontSize: Value(fontSize),
        ),
      );
  }

  Future<void> toggleDarkmode(bool toggle) async{
    await (db.update(db.appSettings)
      ..where((t) => t.id.equals(1)))
      .write(
        AppSettingsCompanion(
          isDarkMode: Value(toggle),
        )
      );
    }

  Future<bool?> isDarkmode() async{
    final query = (db.selectOnly(db.appSettings)
    ..addColumns([db.appSettings.isDarkMode]));
    final result = await query.getSingle();
    final isDarkMode = result.read(db.appSettings.isDarkMode);
    return isDarkMode;
  }

  Future<void> nullPersonaId() async{
    await (db.update(db.appSettings)
      ..where((t) => t.id.equals(1)))
      .write(
        const AppSettingsCompanion(
          defaultPersonaId: Value(null),
        )
      );
  }
}
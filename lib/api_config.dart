import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/textformfield.dart';
import 'package:chatia_proj/models/api_settings.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:flutter/material.dart';

class ApiConfigForm extends StatefulWidget {
  const ApiConfigForm({super.key});

  @override
  State<ApiConfigForm> createState() => _ApiConfigFormState();
}

class _ApiConfigFormState extends State<ApiConfigForm> {
  static const String _deepseekUrl = 'https://api.deepseek.com';
  static const String _openrouterUrl = 'https://openrouter.ai/api';
  static const String _customValue = 'custom';

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _baseUrlController = TextEditingController();
  final TextEditingController _apiKeyController = TextEditingController();
  final TextEditingController _modelIdController = TextEditingController();
  late Future<AppSetting?> _appSettings;

  //Settings loaded from the database. Used to populate the fields whenever
  //the user switches the selected API profile.
  AppSetting? _loadedSettings;

  //The dropdown value: the DeepSeek/OpenRouter url or 'custom'.
  String? _selectedProfile;
  bool _initialized = false;

  bool get _isCustomProfile => _selectedProfile == _customValue;

  @override
  void initState(){
    super.initState();
    _appSettings = locator<AppsettingsRepository>().getAppSettings();
  }

  @override
  void dispose() {
    super.dispose();
    _baseUrlController.dispose();
    _apiKeyController.dispose();
    _modelIdController.dispose();
  }

  /// Determines the API profile from the last used connection (apiUrl) and
  /// loads its values into the text fields.
  void _loadFromSettings(AppSetting settings){
    _loadedSettings = settings;

    final String? lastApiUrl = settings.apiUrl;
    if(lastApiUrl == _deepseekUrl){
      _selectedProfile = _deepseekUrl;
    }
    else if(lastApiUrl == _openrouterUrl){
      _selectedProfile = _openrouterUrl;
    }
    else{
      _selectedProfile = _customValue;
    }

    //The text fields always start with the last used connection values.
    _apiKeyController.text = settings.apiKey ?? '';
    _modelIdController.text = settings.modelId ?? '';
    _baseUrlController.text = settings.apiUrl ?? '';

    _initialized = true;
  }

  /// One-time migration: saves the last used connection into the matching
  /// profile-specific columns when they are still empty.
  Future<void> _backfillLastUsedProfile(AppSetting settings) async {
    try{
      final String? lastApiUrl = settings.apiUrl;
      if(lastApiUrl == null || lastApiUrl.isEmpty) return;

      if(lastApiUrl.toLowerCase().contains('deepseek')){
        final bool emptyKey = settings.deepseekApiKey == null || settings.deepseekApiKey!.isEmpty;
        final bool emptyModel = settings.deepseekModelId == null || settings.deepseekModelId!.isEmpty;
        if(emptyKey && emptyModel){
          await locator<AppsettingsRepository>().saveAPIConnection(
            settings.apiUrl ?? '', settings.apiKey ?? '', settings.modelId ?? '',
            deepseekApiKey: settings.apiKey ?? '',
            deepseekModelId: settings.modelId ?? '',
          );
        }
      }
      else if(lastApiUrl.toLowerCase().contains('openrouter')){
        final bool emptyKey = settings.openrouterApiKey == null || settings.openrouterApiKey!.isEmpty;
        final bool emptyModel = settings.openrouterModelId == null || settings.openrouterModelId!.isEmpty;
        if(emptyKey && emptyModel){
          await locator<AppsettingsRepository>().saveAPIConnection(
            settings.apiUrl ?? '', settings.apiKey ?? '', settings.modelId ?? '',
            openrouterApiKey: settings.apiKey ?? '',
            openrouterModelId: settings.modelId ?? '',
          );
        }
      }
    }
    catch(e){
      debugPrint("Error on backfilling the last used API profile: $e");
    }
  }

  /// Populates the text fields with the information stored in the database for
  /// the newly selected API profile.
  void _onProfileChanged(String? profileValue){
    final settings = _loadedSettings;
    if(settings == null || profileValue == null) return;

    setState(() {
      _selectedProfile = profileValue;
      if(profileValue == _deepseekUrl){
        _apiKeyController.text = settings.deepseekApiKey ?? '';
        _modelIdController.text = settings.deepseekModelId ?? '';
      }
      else if(profileValue == _openrouterUrl){
        _apiKeyController.text = settings.openrouterApiKey ?? '';
        _modelIdController.text = settings.openrouterModelId ?? '';
      }
      else{
        _apiKeyController.text = settings.customApiKey ?? '';
        _modelIdController.text = settings.customModelId ?? '';
        _baseUrlController.text = settings.customApiUrl ?? '';
      }
    });
  }

  void _connect() async {
    if (_formKey.currentState?.validate() ?? false) {
      final settings = _loadedSettings;
      if(settings == null) return;

      final String apiKey = _apiKeyController.text;
      final String modelId = _modelIdController.text;
      final String apiUrl;
      String? deepseekApiKey;
      String? deepseekModelId;
      String? openrouterApiKey;
      String? openrouterModelId;
      String? customApiUrl;
      String? customApiKey;
      String? customModelId;

      if(_selectedProfile == _deepseekUrl){
        apiUrl = _deepseekUrl;
        deepseekApiKey = apiKey;
        deepseekModelId = modelId;
      }
      else if(_selectedProfile == _openrouterUrl){
        apiUrl = _openrouterUrl;
        openrouterApiKey = apiKey;
        openrouterModelId = modelId;
      }
      else{
        apiUrl = _baseUrlController.text;
        customApiUrl = apiUrl;
        customApiKey = apiKey;
        customModelId = modelId;
      }

      await locator<AppsettingsRepository>().saveAPIConnection(
        apiUrl,
        apiKey,
        modelId,
        deepseekApiKey: deepseekApiKey,
        deepseekModelId: deepseekModelId,
        openrouterApiKey: openrouterApiKey,
        openrouterModelId: openrouterModelId,
        customApiUrl: customApiUrl,
        customApiKey: customApiKey,
        customModelId: customModelId,
      );

      //Reload the settings so profile switches after saving show fresh data.
      final updatedSettings = await locator<AppsettingsRepository>().getAppSettings();
      if(updatedSettings != null){
        _loadedSettings = updatedSettings;
      }

      final newApiSettings = ApiSettings(apiUrl: apiUrl, apiKey: apiKey, modelId: modelId, connected: false);
      final connResult = await newApiSettings.connect();
      if(connResult == true){
        SnackbarService.showSnackbar("Connected");
      }
      else{
        SnackbarService.showSnackbar("Invalid API configuration.");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('API Connection'),
        ),
        body: FutureBuilder<AppSetting?>(
          future: _appSettings,
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return ErrorPage(errorException: snapshot.error);
            }
            final AppSetting? settings = snapshot.data;
            if(settings == null){
              return const ErrorPage(errorException: "O app não conseguiu obter as configurações. Reinstale seu aplicativo.");
            }
            if(!_initialized){
              _loadFromSettings(settings);
              //one-time migration of the last used connection into its profile.
              _backfillLastUsedProfile(settings);
            }
            final String selectedProfile = _selectedProfile ?? _customValue;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedProfile,
                      decoration: const InputDecoration(
                        labelText: 'API Profile',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: _deepseekUrl,
                          child: Text('DeepSeek'),
                        ),
                        DropdownMenuItem(
                          value: _openrouterUrl,
                          child: Text('OpenRouter'),
                        ),
                        DropdownMenuItem(
                          value: _customValue,
                          child: Text('Custom'),
                        ),
                      ],
                      onChanged: _onProfileChanged,
                    ),
                    const SizedBox(height: 16),
                    //The API URL field only appears for the Custom profile.
                    if(_isCustomProfile) ...[
                      CustomTextFormField(
                        controller: _baseUrlController,
                        label: const Text("API Base URL"),
                        hint: const Text("https://api.example.com"),
                        keyboardType: TextInputType.url,
                        textCapitalization: TextCapitalization.none,
                        autocorrect: false,
                        maxLines: 1,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the API base URL';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                    CustomTextFormField(
                      controller: _apiKeyController,
                      label: const Text("API Key"),
                      hint: const Text("Enter your API key"),
                      obscureText: true,
                      autocorrect: false,
                      keyboardType: TextInputType.visiblePassword,
                      textCapitalization: TextCapitalization.none,
                      maxLines: 1,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the API key';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: _modelIdController,
                      label: const Text("Model ID"),
                      hint: const Text("GPT-4 or other model identifier"),
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.none,
                      autocorrect: false,
                      maxLines: 1,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the model ID';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    FutureButton(
                      child: const Text("Connect"),
                      onPressed: () async => _connect(),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

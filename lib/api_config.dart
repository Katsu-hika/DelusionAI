import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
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
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _baseUrlController = TextEditingController();
  final TextEditingController _apiKeyController = TextEditingController();
  final TextEditingController _modelIdController = TextEditingController();
  late Future<ApiSettings> _apiSettings;

  @override
  void initState(){
    super.initState();
    _apiSettings = locator<AppsettingsRepository>().getAPIConnection();
  }

  @override
  void dispose() {
    super.dispose();
    _baseUrlController.dispose();
    _apiKeyController.dispose();
    _modelIdController.dispose();
  }

  void _connect() async {
    if (_formKey.currentState?.validate() ?? false) {
      final newApiSettings = ApiSettings(apiUrl: _baseUrlController.text, apiKey: _apiKeyController.text, modelId: _modelIdController.text, connected: false);
      locator<AppsettingsRepository>().saveAPIConnection(newApiSettings.apiUrl, newApiSettings.apiKey, newApiSettings.modelId);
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
        body: FutureBuilder(
          future: _apiSettings,
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return ErrorPage(errorException: snapshot.error);
            }
            if(!snapshot.hasData){
              return const ErrorPage(errorException: "O app não conseguiu obter as configurações. Reinstale seu aplicativo.");
            }
            final apiConnection = snapshot.data!;
            _baseUrlController.text = apiConnection.apiUrl;
            _apiKeyController.text = apiConnection.apiKey;
            _modelIdController.text = apiConnection.modelId;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    CustomTextFormField(
                      controller: _baseUrlController,
                      label: const Text("API Base URL"),
                      hint: const Text("https://api.example.com"),
                      keyboardType: TextInputType.url,
                      textCapitalization: TextCapitalization.none,
                      maxLines: 1,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the API base URL';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: _apiKeyController,
                      label: const Text("API Key"),
                      hint: const Text("Enter your API key"),
                      obscureText: true,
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

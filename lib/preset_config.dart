import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/presets.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:flutter/material.dart';
import 'package:chatia_proj/materials/slider_with_input_row.dart';

class PresetsPage extends StatefulWidget {
  const PresetsPage({super.key});

  @override
  State<PresetsPage> createState() => _PresetsPageState();
}

class _PresetsPageState extends State<PresetsPage> {
  late Future<Presets> futurePresets;
  // Valores iniciais padrão
  int _maxResponseLength = 1024;
  double _temperature = 1.00;
  double _frequencyPenalty = 0.00;
  double _presencePenalty = 0.00;
  int _topK = 40;
  double _topP = 0.95;
  double _repetitionPenalty = 1.10;
  double _minP = 0.050;
  double _topA = 0.000;
  final ValueNotifier<bool> _dadosInicializados = ValueNotifier(false);


  void _saveConfigs() async {
    final newPresets = Presets(
      maxResponseLength: _maxResponseLength,
      temperature: _temperature,
      frequencyPenalty: _frequencyPenalty,
      presencePenalty: _presencePenalty,
      topK: _topK,
      topP: _topP,
      repetitionPenalty: _repetitionPenalty,
      minP: _minP,
      topA: _topA,
    );
    final result = await locator<AppsettingsRepository>().savePresets(newPresets);
    if(result == true){
      SnackbarService.showSnackbar('Saved.');
    }
    else{
      SnackbarService.showSnackbar('Invalid presets.');
    }
  }

  @override
  void initState(){
    super.initState();
    futurePresets = locator<AppsettingsRepository>().getPresets();
  }

  @override
  void dispose(){
    super.dispose();
    _dadosInicializados.dispose();
  }

  void setValues(Presets presets){
    _maxResponseLength = presets.maxResponseLength;
    _temperature = presets.temperature;
    _frequencyPenalty = presets.frequencyPenalty;
    _presencePenalty = presets.presencePenalty;
    _topK = presets.topK;
    _topP = presets.topP;
    _repetitionPenalty = presets.repetitionPenalty;
    _minP = presets.minP;
    _topA = presets.topA;
    _dadosInicializados.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Generation Config"),
          actions: [
            FutureTextButton(child: const Text("Save"), onPressed: () async => _saveConfigs()),
          ],
        ),
        body: SafeArea(
          child: FutureBuilder(
            future: futurePresets, 
            builder: (context, snapshot){
              if(snapshot.connectionState == ConnectionState.waiting){
                return const Center(child: CircularProgressIndicator());
              }
              if(snapshot.hasError){
                return ErrorPage(errorException: snapshot.error);
              }
              if(!snapshot.hasData){
                return const ErrorPage(errorException: "The app could not retrieve the settings. Please reinstall the application.");
              }

              final presets = snapshot.data!;
              if(_dadosInicializados.value == false) {
                setValues(presets);
              }
              return ValueListenableBuilder<bool>(
                valueListenable: _dadosInicializados, 
                builder: (context, dadosInicializados, _){
                  if(dadosInicializados == false){
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Column(
                    children: [
                      const Text("If you are unsure about what you are changing, leave the options as they are.", textAlign: TextAlign.center, style: TextStyle(color: Colors.red),),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SliderWithInputRow(
                                label: 'Max response length (tokens)',
                                min: 512,
                                max: 2000000,
                                value: _maxResponseLength.toDouble(),
                                decimalPlaces: 0,
                                onChanged: (val) => setState(() => _maxResponseLength = val.toInt()),
                              ),
                              SliderWithInputRow(
                                label: 'Temperature',
                                min: 0.00,
                                max: 2.00,
                                value: _temperature,
                                decimalPlaces: 2,
                                onChanged: (val) => setState(() => _temperature = val),
                              ),
                              SliderWithInputRow(
                                label: 'Frequency Penalty',
                                min: -2.00,
                                max: 2.00,
                                value: _frequencyPenalty,
                                decimalPlaces: 2,
                                onChanged: (val) => setState(() => _frequencyPenalty = val),
                              ),
                              SliderWithInputRow(
                                label: 'Presence Penalty',
                                min: -2.00,
                                max: 2.00,
                                value: _presencePenalty,
                                decimalPlaces: 2,
                                onChanged: (val) => setState(() => _presencePenalty = val),
                              ),
                              SliderWithInputRow(
                                label: 'Top K',
                                min: 0,
                                max: 500,
                                value: _topK.toDouble(),
                                decimalPlaces: 0,
                                onChanged: (val) => setState(() => _topK = val.toInt()),
                              ),
                              SliderWithInputRow(
                                label: 'Top P',
                                min: 0.00,
                                max: 1.00,
                                value: _topP,
                                decimalPlaces: 2,
                                onChanged: (val) => setState(() => _topP = val),
                              ),
                              SliderWithInputRow(
                                label: 'Repetition Penalty',
                                min: 1.00,
                                max: 2.00,
                                value: _repetitionPenalty,
                                decimalPlaces: 2,
                                onChanged: (val) => setState(() => _repetitionPenalty = val),
                              ),
                              SliderWithInputRow(
                                label: 'Min P',
                                min: 0.00,
                                max: 1.00,
                                value: _minP,
                                decimalPlaces: 3,
                                onChanged: (val) => setState(() => _minP = val),
                              ),
                              SliderWithInputRow(
                                label: 'Top A',
                                min: 0.00,
                                max: 1.00,
                                value: _topA,
                                decimalPlaces: 3,
                                onChanged: (val) => setState(() => _topA = val),
                              ),
                              // Main Prompt fica desativado até podermos criar uma customizada para a Visual Novel.
                              /*const SizedBox(height: 24),
                              CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                title: const Text('Request model reasoning'),
                                subtitle: const Text(
                                  'Allows the model to return its thinking process. This setting affects visibility only.',
                                ),
                                value: _requestModelReasoning,
                                onChanged: (val) {
                                  setState(() {
                                    _requestModelReasoning = val ?? false;
                                  });
                                },
                              ),
                              const SizedBox(height: 16),
                              DropdownButtonFormField<String>(
                                decoration: const InputDecoration(
                                  labelText: 'Reasoning effort',
                                  border: OutlineInputBorder(),
                                ),
                                initialValue: _reasoningEffort,
                                items: _reasoningEffortOptions.map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  setState(() {
                                    if (val != null) _reasoningEffort = val;
                                  });
                                },
                              ),*/
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      // Rodapé com o botão Salvar
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: SizedBox(
                          width: double.infinity,
                            child: FutureButton(child: const Text("Reset to Default"), onPressed: () async => _resetConfigs()),

                        ),
                      ),
                    ],
                  );
                }
              );
            })
        ),
      ),
    );
  }
  
  void _resetConfigs() {
    setState(() {
      _maxResponseLength = 1024;
      _temperature = 1.00;
      _frequencyPenalty = 0.00;
      _presencePenalty = 0.00;
      _topK = 40;
      _topP = 0.95;
      _repetitionPenalty = 1.10;
      _minP = 0.050;
      _topA = 0.000;
    });
    SnackbarService.showSnackbar("Presets have been restored to default");
    
  }
}
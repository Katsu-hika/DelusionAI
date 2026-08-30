import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/textformfield.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/theme_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late Stream<AppSetting?> appSettingStream;
  final TextEditingController _nameController = TextEditingController();
  bool _themeApplied = false;
  final _newPersonaFormKey = GlobalKey<FormState>();

  @override
  void initState(){
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    appSettingStream = locator<AppsettingsRepository>().watchAppSettings();
  }

  @override
  void dispose(){
    super.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _nameController.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final db = locator<AppsettingsRepository>();
    final themeNotifier = context.read<ThemeNotifier>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(vertical: 100, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            spacing:15,
            children: [
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("CHAT", style: TextStyle(fontSize: 70, fontWeight: FontWeight.w600)),
                        Text(" IA", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold))
                      ]
                    ),
                    Text("PROJECT", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    
                  ],
                ),
              ),
              StreamBuilder(
                stream: db.watchAppSettings(),
                builder: (context, snapshot) {
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return loadingSettings();
                  }
                  if(snapshot.hasError){
                    return throwErrorWidget(snapshot.error ?? "Unknown Error");
                  }
                  if(snapshot.data == null){
                    debugPrint("App settings not detected, creating one...");
                    locator<AppsettingsRepository>().createAppSettings();
                    return loadingSettings();
                    //return throwErrorWidget("Unable to load the app settings. It doesn't exist");
                  }
                  final int? defaultPersonaId = snapshot.data!.defaultPersonaId;
                  final bool isDarkMode = snapshot.data!.isDarkMode;

                  // ✅ Apply theme once, after the frame, without triggering a rebuild loop
                  if (!_themeApplied) {
                    _themeApplied = true;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      themeNotifier.toggleTheme(isDarkMode);
                    });
                  }

                  // Handle persona registration
                  if (defaultPersonaId == null) {
                    return newPersonaWidget();
                  }

                  // ✅ Navigate only after theme is applied
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) context.go('/');
                  });

                  return const Text("Joining in");
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget loadingSettings(){
    return const Column(
      spacing: 10,
      children: [
        CircularProgressIndicator(),
        Text("Loading settings...", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300)),
      ],
    );
  }

  Widget throwErrorWidget(Object error){
    return Column(
      spacing: 10,
      children: [
        const Text("Oops! Something went wrong."),
        Text("$error")
      ],
    );
  }

  Widget newPersonaWidget(){
    return Form(
      key: _newPersonaFormKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 5,
        children: [
          const Text(
            "Welcome to ChatAI Project!", 
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.normal,
            ),
          ),
          const Text(
            "Before getting started, you must set a persona name.\nThis can be changed at any time on Settings.",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            controller: _nameController, 
            label: const Text("Persona Name"),
            maxLines: 1, 
            keyboardType: TextInputType.name,
            validator: (name){
              if(name == null || name.isEmpty){
                return "Please provide a persona name";
              }
              return null;
            },
          ),
          const SizedBox(height: 10),
          FutureButton(
            width: double.infinity, 
            onPressed: () async {
              if(_newPersonaFormKey.currentState!.validate()){
                final personaName = _nameController.text;
                final newPersona = Character(name: personaName, isPersona: true);
                final id = await locator<CharacterRepository>().saveCharacter(newPersona);
                await locator<AppsettingsRepository>().setDefaultPersona(id);
              }
            },
            child: const Text("Save and continue")
          ),
        ],
      ),
    );
  }
}
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:flutter/material.dart';

class AppsettingsDebug extends StatefulWidget {
  const AppsettingsDebug({super.key});

  @override
  State <AppsettingsDebug> createState() => AppsettingsDebugState();
}

class AppsettingsDebugState extends State<AppsettingsDebug> {
  late Future<AppSetting?> appSettingFuture;

  @override
  void initState(){
    super.initState();
    appSettingFuture = locator<AppsettingsRepository>().getAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: FutureBuilder(
          future: appSettingFuture,
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator(),);
            }
            if(snapshot.hasError){
              return Center(child: Text("Snapshot deu erro\n${snapshot.error}"));
            }
            try{
              final appSetting = snapshot.data;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsetsGeometry.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 30,
                    children: [
                      FutureButton(
                        onPressed: () async {
                          try{
                            await locator<AppsettingsRepository>().deleteAppSettings();
                            SnackbarService.showSnackbar("All settings have probably been removed. Reopen the app and check the results of your actions.");
                          }
                          catch(e){
                            debugPrint("Ocorreu um erro ao tentar excluir o app settings\n$e");
                          }
                        },
                        child: const Text("Reset app settings"),
                      ),
                      Text("id = ${appSetting?.id ?? "null"}"),
                      Text("defaultPersonaId = ${appSetting?.defaultPersonaId ?? "null"}"),
                      Text("apiUrl = ${appSetting?.apiUrl ?? "null"}"),
                      Text("apiKey = ${appSetting?.apiKey?.isEmpty ?? "null"}"),
                      Text("modelId = ${appSetting?.modelId ?? "null"}"),
                      Text("contextSize = ${appSetting?.contextSize ?? "null"}"),
                      Text("maxTokens = ${appSetting?.maxTokens ?? "null"}"),
                      Text("temperature = ${appSetting?.temperature ?? "null"}"),
                      Text("frequencyPenalty = ${appSetting?.frequencyPenalty ?? "null"}"),
                      Text("presencePenalty = ${appSetting?.presencePenalty ?? "null"}"),
                      Text("topK = ${appSetting?.topK ?? "null"}"),
                      Text("topP = ${appSetting?.topP ?? "null"}"),
                      Text("repetitionPenalty = ${appSetting?.repetitionPenalty ?? "null"}"),
                      Text("minP = ${appSetting?.minP ?? "null"}"),
                      Text("topA = ${appSetting?.topA ?? "null"}"),
                      Text("mainPrompt = ${appSetting?.mainPrompt ?? "null"}"),
                      Text("reasoning = ${appSetting?.reasoning ?? "null"}"),
                      Text("chatShieldColor = ${appSetting?.chatShieldColor ?? "null"}"),
                      Text("chatBaseTextColor = ${appSetting?.chatBaseTextColor ?? "null"}"),
                      Text("chatQuoteTextColor = ${appSetting?.chatQuoteTextColor ?? "null"}"),
                      Text("chatAsteriskTextColor = ${appSetting?.chatAsteriskTextColor ?? "null"}"),
                      Text("enableChatShield = ${appSetting?.enableChatShield ?? "null"}"),
                      Text("isDarkMode = ${appSetting?.isDarkMode ?? "null"}"),
                    ],
                  )
                )
              );
            }
            catch(e){
              return Center(child: Text("Caiu no catch\n$e"),);
            }
          }
        )
      )
    );
  }
}
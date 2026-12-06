//We will adapt it to vn chat customizable
//TODO: TODOS VALUELISTENABLE DEVEM SER DISPENSADOS!!!!!!! double check it

/*import 'dart:io';
import 'dart:ui';

import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/materials/chat_input.dart';
import 'package:chatia_proj/materials/message_tile.dart';
import 'package:chatia_proj/materials/streaming_markup_parser.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/message.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:go_router/go_router.dart';

class CustomizableChat extends StatefulWidget {
  final AppSetting appSetting;
  final Character character;
  final Character persona;

  const CustomizableChat({super.key, required this.appSetting, required this.character, required this.persona});

  @override
  State<CustomizableChat> createState() => _CustomizableChatState();
}


class _CustomizableChatState extends State<CustomizableChat> {
  final List<Message> placeholderMessages = [
    Message(chatId: -1, senderId: -1, isPersona: true, content: '*BIP BIP* "Essa é uma mensagem de teste"', timestamp: DateTime.now()),
    Message(chatId: -1, senderId: -1, isPersona: false, content: '**BOP BOP** Essa é outra mensagem de teste. "Testando *Testado* **Testado** ***Testado***"', timestamp: DateTime.now()),
    Message(chatId: -1, senderId: -1, isPersona: true, content: '"Lorem ipsum bla bla bla bla bla lorem ipsum não sei o que e mais bla bla bla" Lorem Ipsum Maria José bla bla bla **Lorem ipsum** ***Lorem ipsum***', timestamp: DateTime.now()),
    Message(chatId: -1, senderId: -1, isPersona: false, content: '"Você sabia que em termos de compatibilidade com os humanos..." Lorem ipsum é a melhor espécie para **REPRODUÇÃO**???', timestamp: DateTime.now()),
  ];

  //consts
  static const int chatBaseTextIndex = 0;
  static const int chatQuoteTextIndex = 1;
  static const int chatAsteriskTextIndex = 2;
  static const int chatCharacterNameIndex = 3;
  static const int chatPersonaNameIndex = 4;
  static const int chatFontSizeIndex = 5;

  //chatbasetext, chatquotetext, chatasterisktext, chatCharacterNameColor, chatPersonaNameColor chatFontSize
  ValueNotifier<List<dynamic>> placeholderTextStyle = ValueNotifier([null, null, null, null, null, null]);
  //toggle chat shield e color
  ValueNotifier<List<dynamic>> chatShieldNotifier = ValueNotifier([null, null]);
  
  void atualizarTextStyle(int index, dynamic newValue) {
    // 1. Criamos uma cópia da lista atual
    List<dynamic> novaLista = [...placeholderTextStyle.value];
    
    // 2. Modificamos o índice desejado na cópia
    novaLista[index] = newValue;
    
    // 3. Atribuímos a nova lista ao ValueNotifier. 
    // Isso muda a referência e dispara a reconstrução da tela!
    placeholderTextStyle.value = novaLista;
  }

  void atualizarChatShieldOptions(int index, dynamic value){
    //criamos uma cópia da chat shield options modificado
    List<dynamic> newChatShieldOptions = [...chatShieldNotifier.value];

    //modificamos a indice desejada na cópia
    newChatShieldOptions[index] = value;

    //atribuimos a nova lista ao value notifier
    chatShieldNotifier.value = newChatShieldOptions;
  }


  @override
  Widget build(BuildContext context) {
    //inicia a cor do tema
    final Color themeColor = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // Desfoca a lista atrás dela
            child: Container(color: Colors.transparent),
          ),
        ),
        title: ValueListenableBuilder(valueListenable: placeholderTextStyle, builder: (context, colors, _){
          return Text(
            widget.character.name,
            style: TextStyle(color: colors[chatCharacterNameIndex]),
          );
        }),
          actions: [
            IconButton(
              onPressed: () async{
                final newChatShieldColor = chatShieldNotifier.value[1] ?? widget.appSetting.chatShieldColor ?? Colors.black.withAlpha(140);
                final newChatBaseTextColor = placeholderTextStyle.value[chatBaseTextIndex] ?? widget.appSetting.chatBaseTextColor ?? themeColor;
                final newChatQuoteTextColor = placeholderTextStyle.value[chatQuoteTextIndex] ?? widget.appSetting.chatQuoteTextColor ?? Colors.blue;
                final newChatAsteriskTextColor = placeholderTextStyle.value[chatAsteriskTextIndex] ?? widget.appSetting.chatAsteriskTextColor ?? themeColor;
                final newChatShieldEnable = chatShieldNotifier.value[0] ?? widget.appSetting.enableChatShield ?? false;
                final newChatCharacterNameColor = placeholderTextStyle.value[chatCharacterNameIndex] ?? widget.appSetting.chatCharacterNameColor;
                final newChatPersonaNameColor = placeholderTextStyle.value[chatPersonaNameIndex] ?? widget.appSetting.chatPersonaNameColor;
                final newChatFontSize = placeholderTextStyle.value[chatFontSizeIndex] ?? widget.appSetting.chatFontSize;
                await saveColors(newChatShieldColor, newChatBaseTextColor, newChatQuoteTextColor, newChatAsteriskTextColor, newChatCharacterNameColor, newChatPersonaNameColor, newChatFontSize, newChatShieldEnable);
                SnackbarService.showSnackbar("Modifications have been saved.");
                locator<GoRouter>().pop();
              }, 
              icon: const Icon(Icons.save)
            ),
            PopupMenuButton<String>(
              position: PopupMenuPosition.under,
              icon: Container(
                padding: const EdgeInsets.all(8),
                child: const Icon(Icons.more_horiz),
              ),
              itemBuilder: (BuildContext context) => [
                PopupMenuItem<String>(
                  value: 'toggle chat shield',
                  child: Text(
                    chatShieldNotifier.value[0] == null
                      ? widget.appSetting.enableChatShield
                        ? "Disable transparent background"
                        : "Enable transparent background"
                      : chatShieldNotifier.value[0]!
                        ? "Disable transparent background"
                        : "Enable transparent background"
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'edit shield color',
                  child: Text("Edit Transparency"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit base text color',
                  child: Text("Edit Base Text Color"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit quote text color',
                  child: Text("Edit Quote Text Color"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit asterisk text color',
                  child: Text("Edit Asterisk Text Color"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit character name color',
                  child: Text("Edit Character Name Color"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit persona name color',
                  child: Text("Edit Persona Name Color"),
                ),
                const PopupMenuItem<String>(
                  value: 'edit font size',
                  child: Text("Change Font Size"),
                ),
              ],
              onSelected: (String value) async{
                switch(value){
                  case 'toggle chat shield':
                    if(chatShieldNotifier.value[0] != null){
                      atualizarChatShieldOptions(0, !chatShieldNotifier.value[0]!);
                    }
                    break;

                  case 'edit shield color':
                    //edit shield color aqui
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: chatShieldNotifier.value[1] ?? widget.appSetting.chatShieldColor ?? Colors.black.withAlpha(140),
                              onColorChanged: (color) => atualizarChatShieldOptions(1, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit base text color':
                   //edit text color aqui
                   //edit shield color aqui
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: placeholderTextStyle.value[chatBaseTextIndex] ?? widget.appSetting.chatBaseTextColor ?? themeColor,
                              onColorChanged: (color) => atualizarTextStyle(chatBaseTextIndex, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit quote text color':
                   //edit quote text color aqui
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: placeholderTextStyle.value[chatQuoteTextIndex] ?? widget.appSetting.chatQuoteTextColor ?? Colors.blue,
                              onColorChanged: (color) => atualizarTextStyle(chatQuoteTextIndex, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit asterisk text color':
                   //edit text color aqui
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: placeholderTextStyle.value[chatAsteriskTextIndex] ?? widget.appSetting.chatAsteriskTextColor ?? themeColor,
                              onColorChanged: (color) => atualizarTextStyle(chatAsteriskTextIndex, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit character name color':
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: placeholderTextStyle.value[chatCharacterNameIndex] ?? widget.appSetting.chatCharacterNameColor ?? themeColor,
                              onColorChanged: (color) => atualizarTextStyle(chatCharacterNameIndex, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit persona name color':
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.black.withAlpha(50),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: placeholderTextStyle.value[chatPersonaNameIndex] ?? widget.appSetting.chatPersonaNameColor ?? themeColor,
                              onColorChanged: (color) => atualizarTextStyle(chatPersonaNameIndex, color),
                              enableAlpha: true, // Ativa o slider de opacidade
                              displayThumbColor: true,
                              paletteType: PaletteType.hsvWithHue, // Estilo do seletor
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;

                  case 'edit font size':
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text("Font Size"),
                          content: SizedBox(
                            width: double.infinity,
                            height: 100,
                            child: Row(
                              children: [
                                Expanded(
                                  child: ValueListenableBuilder(
                                    valueListenable: placeholderTextStyle,
                                    builder: (context, textStyle, child) {
                                      return Slider(
                                        min: 1.0,
                                        max: 50.0,
                                        value: textStyle[chatFontSizeIndex] ?? widget.appSetting.chatFontSize ?? 14,
                                        onChanged: (value) => atualizarTextStyle(chatFontSizeIndex, value),
                                        divisions: 490,
                                        label: "${textStyle[chatFontSizeIndex]}",
                                      );
                                    }
                                  ),
                                )
                              ],
                            ),
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Fechar'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                    break;
                }
              },
            )
          ],
        ), 
        body: Stack(
          children: [
            if (widget.character.bannerPath != null)...[
              ValueListenableBuilder<List<dynamic>>(
                valueListenable: chatShieldNotifier, 
                builder: (context, chatShieldOptions, _){
                  if(chatShieldOptions[0] == null){
                    atualizarChatShieldOptions(0, widget.appSetting.enableChatShield); 
                  }
                  //chat shield
                  if(chatShieldOptions[0] ?? widget.appSetting.enableChatShield){
                    return Stack(
                      children: [
                        //background
                        Positioned.fill(
                          child: Image.file(
                            File(widget.character.bannerPath!), // Usa o arquivo temporário da memória
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned.fill(
                          child: Container(
                            color: chatShieldOptions[1] ?? widget.appSetting.chatShieldColor ?? Colors.black.withAlpha(120)
                          ),
                        )
                      ],
                    );
                  }else{
                    return Positioned.fill(
                      child: ShaderMask(
                        // O BlendMode.dstIn faz com que a opacidade do gradiente 
                        // seja aplicada diretamente na imagem
                        blendMode: BlendMode.dstIn,
                        shaderCallback: (bounds){
                          return const LinearGradient(
                            begin: Alignment.topLeft, //começa de cima
                            end: Alignment.bottomRight, //termina embaixo
                            colors: [
                              Colors.white,
                              Colors.transparent
                            ],
                            // Opcional: você pode ajustar onde o fade começa/termina com stops
                            stops: [0.0, 0.5],
                          ).createShader(bounds);
                        },
                        child: Image.file(
                          File(widget.character.bannerPath!), // Usa o arquivo temporário da memória
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
            SafeArea(
              child:Column(
                children: [
                  Expanded(
                    //escudo
                    child: ValueListenableBuilder<List<dynamic>>(
                      valueListenable: placeholderTextStyle, 
                      builder: (context, chatStyle, child) {
                        //init the chat text colors
                        chatStyle[chatBaseTextIndex] ??= widget.appSetting.chatBaseTextColor ?? themeColor;
                        chatStyle[chatQuoteTextIndex] ??= widget.appSetting.chatQuoteTextColor ?? Colors.blue;
                        chatStyle[chatAsteriskTextIndex] ??= widget.appSetting.chatAsteriskTextColor ?? themeColor;
                        chatStyle[chatCharacterNameIndex] ??= widget.appSetting.chatCharacterNameColor;
                        chatStyle[chatPersonaNameIndex] ??= widget.appSetting.chatPersonaNameColor;
                        chatStyle[chatFontSizeIndex] ??= widget.appSetting.chatFontSize; 
                        return ListView.separated(
                          reverse: true,
                          itemCount: placeholderMessages.length,
                          itemBuilder: (context, index) {
                            //already completed messages from chatlog
                            if(index == 0 || index == 2){
                              try{
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: MessageTile(
                                    character: widget.persona, 
                                    message: placeholderMessages[index],
                                    style: CustomTextStyle(
                                      baseTextColor: chatStyle[chatBaseTextIndex], 
                                      quotedTextColor: chatStyle[chatQuoteTextIndex], 
                                      asteriskTextColor: chatStyle[chatAsteriskTextIndex], 
                                      characterNameColor: chatStyle[chatPersonaNameIndex],
                                      fontSize: chatStyle[chatFontSizeIndex],
                                    ),
                                    onLongPress: () => null
                                  ),
                                );
                              }
                              catch(e){
                                return Center(child:Text("Oops! Ocorreu um erro ao construir a mensagem!\nErro: $e"));
                              }
                            }
                            else{
                              try{
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: MessageTile(
                                    character: widget.character, 
                                    message: placeholderMessages[index],
                                    style: CustomTextStyle(
                                      baseTextColor: chatStyle[chatBaseTextIndex], 
                                      quotedTextColor: chatStyle[chatQuoteTextIndex], 
                                      asteriskTextColor: chatStyle[chatAsteriskTextIndex], 
                                      characterNameColor: chatStyle[chatCharacterNameIndex],
                                      fontSize: chatStyle[chatFontSizeIndex],
                                    ),
                                    onLongPress: () => null
                                  ),
                                );
                              }
                              catch(e){
                                return Center(child:Text("Oops! Ocorreu um erro ao construir a mensagem!\nErro: $e"));
                              }
                            }
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 10);
                          },
                        );
                      }
                    ),
                  ),
                  ChatInputField(
                    isStreaming: false,
                    onSendMessage: (text) => null,
                    onStopStream: null,
                  ),
                  const SizedBox(height:15)
                ],
              ),
            ),
          ]
        ),
      );
  }
  
  Future<void> saveColors(Color? newChatShieldColor, Color? newChatBaseTextColor, Color? newChatQuoteTextColor, Color? newChatAsteriskTextColor, Color? newChatCharacterNameColor, Color? newChatPersonaNameColor, double? newChatFontSize, bool enableChatShield) async {
      await locator<AppsettingsRepository>().saveChatStyle(newChatShieldColor, newChatBaseTextColor, newChatQuoteTextColor, newChatAsteriskTextColor, newChatCharacterNameColor, newChatPersonaNameColor, newChatFontSize);
      await locator<AppsettingsRepository>().enableChatShield(enableChatShield);
  }
}*/
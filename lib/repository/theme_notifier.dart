import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier {
  // Inicializa o tema padrão como o do sistema
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  // Getter útil para sabermos se o modo escuro está ativo
  // (Leva em consideração o tema do sistema caso o usuário não tenha escolhido um fixo)
  bool isDarkMode(BuildContext context) {
    if (_themeMode == ThemeMode.system) {
      return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  // Função que altera o tema e notifica os ouvintes (widgets)
  void toggleTheme(bool isDark){
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Isso faz o MaterialApp reconstruir com o novo tema
  }

  Future<void> saveTheme(bool isDark) async{
    await locator<AppsettingsRepository>().toggleDarkmode(isDark);

  }

  void loadTheme() async{
    final bool? isDarkMode = await locator<AppsettingsRepository>().isDarkmode();
    if(isDarkMode != null){
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
      notifyListeners();
    }
    else{
      _themeMode = ThemeMode.system;
    }
  }
}
import 'package:chatia_proj/core/app_theme.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:chatia_proj/repository/theme_notifier.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

//ATENÇÃO: qualquer erro relacionado a uma table não encontrada, é porque a database existente não está deixando criar.
//Utilize um novo banco de daods em database ou busque solucionar o erro.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final router = locator<GoRouter>();
    return MaterialApp.router(
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate
      ],
      supportedLocales: const [
        Locale('pt', 'BR'),
      ],
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: SnackbarService.messengerKey,
      title: 'DelusionAI',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // 3. Define qual tema usar
      // ThemeMode.system: Segue o tema atual do celular do usuário
      // ThemeMode.light: Força o modo claro
      // ThemeMode.dark: Força o modo escuro
      themeMode: context.watch<ThemeNotifier>().themeMode,
    );
  }
}

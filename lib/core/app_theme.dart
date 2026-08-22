import 'package:flutter/material.dart';

class AppTheme {
  // Tema Claro
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
        // Define a paleta de cores global
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 33, 150, 243),
          primary: const Color.fromARGB(255, 33, 150, 243),
          onPrimary: const Color.fromARGB(255, 255, 255, 255),
          surface: const Color.fromARGB(255, 247, 247, 247),
          surfaceContainerLowest: const Color.fromARGB(200, 25, 186, 247),
          onSurface: const Color.fromARGB(255, 58, 61, 58),
          surfaceDim: const Color.fromARGB(255, 36, 36, 41),
          surfaceBright: const Color.fromARGB(255, 49, 51, 56),
          surfaceContainer: const Color.fromARGB(255, 247, 251, 255),
          onSurfaceVariant: const Color.fromARGB(255, 58, 61, 58),
          outline: const Color.fromARGB(80, 47, 47, 47),
        ),
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Color.fromARGB(40, 47, 47, 47)
            ), 
            borderRadius: BorderRadiusGeometry.circular(10)
          )
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: Color.fromARGB(255, 36, 36, 41),
          surfaceTintColor: Colors.white,
        ),
        checkboxTheme: const CheckboxThemeData(
          side: BorderSide (color: Color.fromARGB(255, 58, 61, 58), width: 2)
        ),
        listTileTheme: const ListTileThemeData(
          titleTextStyle: TextStyle(color: Color.fromARGB(255, 58, 61, 58), fontSize: 16),
          subtitleTextStyle: TextStyle(color: Color.fromARGB(255, 91, 95, 91), fontSize:14, fontWeight: FontWeight.w400),
          iconColor: Color.fromARGB(255, 91, 95, 91)
        ),
        inputDecorationTheme: const InputDecorationThemeData(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(120, 47, 47, 47)),
          ),
          filled: true,
          fillColor: Colors.white,
          labelStyle: TextStyle(fontWeight: FontWeight.w500, color: Color.fromARGB(255, 47, 47, 47))
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: Color.fromARGB(255, 25, 186, 247),
          disabledColor: Color.fromARGB(255, 41, 40, 41),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromARGB(255, 25, 186, 247),
          foregroundColor: Colors.white,
          focusColor: Color.fromARGB(255, 78, 208, 255),
        ),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 47, 47, 47),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 47, 47, 47),
            backgroundColor: Colors.white,
          )
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          displayMedium: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          displaySmall: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          headlineLarge: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          headlineMedium: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          headlineSmall: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          titleLarge: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          titleMedium: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          titleSmall: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          bodyLarge: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          bodyMedium: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          bodySmall: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          labelLarge: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          labelMedium: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
          labelSmall: TextStyle(color: Color.fromARGB(255, 58, 61, 58),),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color.fromARGB(255, 33, 150, 243), width: 2),
          )
        )
      );
  }

  // Tema Escuro
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
        // Define a paleta de cores global
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 222, 146, 25),
          primary: const Color.fromARGB(255, 222, 146, 25),
          onPrimary: Colors.white,
          surface: const Color.fromARGB(255, 30, 31, 34),
          surfaceContainerLowest: const Color.fromARGB(255, 239, 150, 16),
          onSurface: Colors.white,
          onSurfaceVariant: const Color.fromARGB(255, 58, 61, 58),
          surfaceDim: const Color.fromARGB(255, 36, 36, 41),
          surfaceBright: const Color.fromARGB(255, 49, 51, 56),
          surfaceContainer: const Color.fromARGB(255, 35, 36, 38),
          outline: const Color.fromARGB(80, 247, 247, 247),
        ),
        appBarTheme: const AppBarThemeData(
          actionsIconTheme: IconThemeData(
            color: Colors.white,
          )
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: const Color.fromARGB(255, 36, 36, 41),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          contentTextStyle: TextStyle(color: Colors.white.withValues(alpha:255)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          surfaceTintColor: Colors.white,
          iconColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: const Color.fromARGB(255, 47, 47, 47),
          shape: RoundedRectangleBorder(side: const BorderSide(color: Color.fromARGB(40, 247, 247, 247)), borderRadius: BorderRadiusGeometry.circular(10))
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Color.fromARGB(255, 36, 36, 41),
          surfaceTintColor: Colors.white,
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: Color.fromARGB(255, 36, 36, 41),
          surfaceTintColor: Colors.white,
        ),
        checkboxTheme: const CheckboxThemeData(
          side: BorderSide (color: Colors.white)
        ),
        listTileTheme: ListTileThemeData(
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 16),
          subtitleTextStyle: TextStyle(color: Colors.white.withAlpha(127), fontSize:14, fontWeight: FontWeight.w400),
          iconColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationThemeData(
          labelStyle: const TextStyle(color: Colors.white),
          floatingLabelStyle: WidgetStateTextStyle.resolveWith(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.focused)) {
                return const TextStyle(color: Color.fromARGB(255, 222, 146, 25));
              }
              return const TextStyle(color: Colors.white);
            },
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(255, 222, 146, 25)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
          filled: true,
          fillColor: const Color.fromARGB(255, 47, 47, 47),
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: Color.fromARGB(255, 222, 146, 25),
          disabledColor: Color.fromARGB(255, 41, 40, 41),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromARGB(255, 222, 146, 25),
          foregroundColor: Colors.white,
          focusColor: Color.fromARGB(255, 78, 208, 255),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color.fromARGB(255, 47, 47, 47),
          )
        ),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            foregroundColor: Colors.white,
          )
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Colors.white),
          displayMedium: TextStyle(color: Colors.white),
          displaySmall: TextStyle(color: Colors.white),
          headlineLarge: TextStyle(color: Colors.white),
          headlineMedium: TextStyle(color: Colors.white),
          headlineSmall: TextStyle(color: Colors.white),
          titleLarge: TextStyle(color: Colors.white),
          titleMedium: TextStyle(color: Colors.white),
          titleSmall: TextStyle(color: Colors.white),
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white),
          labelLarge: TextStyle(color: Colors.white),
          labelMedium: TextStyle(color: Colors.white),
          labelSmall: TextStyle(color: Colors.white),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color.fromARGB(255, 222, 146, 25), width: 2),
          )
        )
      );
  }
}
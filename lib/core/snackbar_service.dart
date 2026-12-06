import 'package:flutter/material.dart';

class SnackbarService {
  // 1. Criamos a chave global estática
  static final GlobalKey<ScaffoldMessengerState> messengerKey = 
      GlobalKey<ScaffoldMessengerState>();

  // 2. Criamos o método que dispensa o contexto
  static void showSnackbar(String message, {int duration = 3, showCloseIcon = false}) {
    messengerKey.currentState?.clearSnackBars(); // Opcional: limpa o snackbar anterior
    
    messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: duration),
        showCloseIcon: showCloseIcon
      ),
    );
  }

  static void showPermanentSnackbar(String message){
    messengerKey.currentState?.clearSnackBars();

    messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        persist: true,
        showCloseIcon: true,
      )
    );
  }
}
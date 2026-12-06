import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ErrorPage extends StatelessWidget {
  final Object? errorException;
  const ErrorPage({this.errorException, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 5,
            children: [
              const Text("Oops! Something went wrong.", style: TextStyle(fontSize: 20)),
              Expanded(
                child: SingleChildScrollView(
                  child: errorException != null
                    ? TextField(controller: TextEditingController(text: "$errorException"), maxLines: null, readOnly: true, style: const TextStyle(fontSize: 15)) 
                    : const SizedBox.shrink(),
                )
              ),
              TextButton(
                onPressed: (){
                  return context.go('/');
                },
                child: const Text("Return to Home Page")
              ),
            ],
          ),
        ),
      ),
    );
  }
}

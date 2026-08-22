import 'package:chatia_proj/materials/focus_mode.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget{
  final TextEditingController? controller;
  final Widget? label;
  final Widget? hint;
  final Widget? helper;
  final int? minLines;
  final int? maxLines;
  final bool? hasFocusMode;
  final TextInputType? keyboardType;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final OutlineInputBorder? border;
  final Function(String)? onChanged;
  final bool? expands;
  final TextCapitalization? textCapitalization;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    this.hint,
    this.helper,
    this.minLines,
    this.maxLines,
    this.hasFocusMode,
    this.onChanged,
    this.keyboardType,
    this.floatingLabelBehavior,
    this.border,
    this.expands,
    this.textCapitalization,
  });

  @override
  Widget build(BuildContext context) {
    return customTextField(context);
  }

  Widget customTextField(BuildContext context){
    if(hasFocusMode != null && hasFocusMode == true){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            minLines: minLines,
            maxLines: maxLines,
            onChanged: onChanged,
            keyboardType: keyboardType,
            expands: expands ?? false,
            textCapitalization: textCapitalization ?? TextCapitalization.sentences,
            decoration: InputDecoration(
              floatingLabelBehavior: floatingLabelBehavior,
              hint: hint,
              helper: helper,
              label: label,
              border: border,
            ),
          ),
          Align(
            alignment: AlignmentGeometry.centerEnd,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullscreenInputPage(
                      controller: controller, 
                      title: label,
                    )
                  )
                );
              },
              child: const Text("Expand")
            ),
          ),
        ]
      );
    }
    else{
      return TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        onChanged: onChanged,
        expands: expands ?? false,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization ?? TextCapitalization.sentences,
        decoration: InputDecoration(
          floatingLabelBehavior: floatingLabelBehavior,
          hint: hint,
          helper: helper,
          label: label,
          border: border,
        ),
      );
    }
  }
}
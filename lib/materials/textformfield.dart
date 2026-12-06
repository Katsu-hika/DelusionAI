import 'package:chatia_proj/materials/focus_mode.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget{
  final TextEditingController? controller;
  final Widget label;
  final Widget? hint;
  final Widget? helper;
  final int? minLines;
  final int? maxLines;
  final bool? hasFocusMode;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextCapitalization? textCapitalization;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final OutlineInputBorder? border;
  final String? focusModeTitle;
  final bool? expands;
  final String? Function(String?)? validator;
  final bool? obscureText;
  final bool? autocorrect;


  const CustomTextFormField({
    super.key,
    this.controller,
    required this.label,
    this.hint,
    this.helper,
    this.minLines,
    this.maxLines,
    this.hasFocusMode,
    this.suffixIcon,
    this.keyboardType,
    this.textCapitalization,
    this.floatingLabelBehavior,
    this.border,
    this.focusModeTitle,
    this.expands,
    this.validator,
    this.obscureText,
    this.autocorrect

  });

  @override
  Widget build(BuildContext context) {
    return customTextField(context);
  }

  Widget customTextField(BuildContext context){
    if(hasFocusMode != null && hasFocusMode == true){
      return Column(
        children: [
          TextFormField(
            keyboardType: keyboardType,
            textCapitalization: textCapitalization ?? TextCapitalization.sentences,
            controller: controller,
            minLines: minLines,
            maxLines: maxLines,
            validator: validator,
            obscureText: obscureText ?? false,
            autocorrect: autocorrect ?? true,
            decoration: InputDecoration(
              label: label,
              hint: hint,
              helper: helper,
              floatingLabelBehavior: floatingLabelBehavior,
              border: border,
              suffixIcon: suffixIcon,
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
      return TextFormField(
        keyboardType: keyboardType,
        textCapitalization: TextCapitalization.sentences,
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        expands: expands ?? false,
        validator: validator,
        obscureText: obscureText ?? false,
        autocorrect: autocorrect ?? true,
        decoration: InputDecoration(
          label: label,
          hint: hint,
          helper: helper,
          floatingLabelBehavior: floatingLabelBehavior,
          border: border,
          suffixIcon: suffixIcon
        ),
      );
    }
  }
}
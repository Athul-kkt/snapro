import 'package:flutter/material.dart';

import '../constents/colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField(
      {super.key,
      this.controller,
      this.maxLines = 1,
      this.obscureText = false,
      this.hintText,
      this.inputType = TextInputType.text,
      this.validator,
      this.submit = _defaultSubmit});
  final TextEditingController? controller;
  final int maxLines;
  final bool obscureText;
  final String? hintText;
  final TextInputType inputType;
  final String? Function(String?)? validator;
  final VoidCallback submit;

  static void _defaultSubmit() {}
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool viewPassword = false;
  _togglePasswordView() {
    setState(() {
      viewPassword = !viewPassword;
    });
  }

  @override
  void initState() {
    setState(() {
      viewPassword = widget.obscureText;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: CustomColor.whiteSecondary,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextFormField(
          obscureText: viewPassword,
          controller: widget.controller,
          keyboardType: widget.inputType,
          maxLines: widget.maxLines,
          onFieldSubmitted: (value) => widget.submit,
          style: const TextStyle(
            color: CustomColor.scaffoldbg,
          ),
          decoration: InputDecoration(
            labelText: widget.hintText,
            contentPadding: const EdgeInsets.all(16),
            filled: true,
            fillColor: CustomColor.whiteSecondary,
            focusedBorder: getInputBorder,
            enabledBorder: getInputBorder,
            border: getInputBorder,
            // hintText: widget.hintText,
            suffixIcon: widget.hintText == 'Password'
                ? IconButton(
                    icon: widget.hintText == 'Password'
                        ? Icon(
                            viewPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          )
                        : SizedBox(),
                    onPressed: _togglePasswordView,
                  )
                : null,
            hintStyle: const TextStyle(
              color: CustomColor.hintDark,
            ),
          ),
          validator: widget.validator,
        ),
      ),
    );
  }

  OutlineInputBorder get getInputBorder {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    );
  }
}

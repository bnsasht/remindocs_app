import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';

class MyTextFormFiledWidget extends StatefulWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.errorText,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final String errorText;
  final bool isObscure;
  final TextInputType keyboardType;

  @override
  State<MyTextFormFiledWidget> createState() => _MyTextFormFiledWidgetState();
}

class _MyTextFormFiledWidgetState extends State<MyTextFormFiledWidget> {
  late bool _hidePassword;

  @override
  void initState() {
    super.initState();
    _hidePassword = widget.isObscure;
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.labelText,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.darkNavy,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          obscureText: _hidePassword,
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          cursorColor: AppColors.primaryBlue,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: AppColors.hint, fontSize: 14),
            filled: true,
            fillColor: AppColors.fieldFill,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _hidePassword = !_hidePassword;
                      });
                    },
                    icon: Icon(
                      _hidePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.greyText,
                    ),
                  )
                : null,
            border: _border(AppColors.fieldBorder),
            enabledBorder: _border(AppColors.fieldBorder),
            focusedBorder: _border(AppColors.primaryBlue, width: 1.5),
            errorBorder: _border(Colors.red),
            focusedErrorBorder: _border(Colors.red, width: 1.5),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return widget.errorText;
            }
            return null;
          },
        ),
      ],
    );
  }
}
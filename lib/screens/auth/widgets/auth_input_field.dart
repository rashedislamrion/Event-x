import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthInputField extends StatelessWidget {
  final String label;
  final String placeholder;
  final TextEditingController controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixWidget;
  final TextInputType keyboardType;
  final int? maxLength;
  final bool optional;
  final FocusNode? focusNode;

  const AuthInputField({
    super.key,
    required this.label,
    required this.placeholder,
    required this.controller,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixWidget,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.optional = false,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            optional ? '$label (Optional)' : label,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1F3A),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF2A2F4A),
              width: 1,
            ),
          ),
          child: Focus(
            onFocusChange: (_) {},
            child: Builder(
              builder: (context) {
                return TextField(
                  controller: controller,
                  obscureText: obscureText,
                  keyboardType: keyboardType,
                  focusNode: focusNode,
                  maxLength: maxLength,
                  inputFormatters: maxLength != null
                      ? [LengthLimitingTextInputFormatter(maxLength)]
                      : null,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                  cursorColor: const Color(0xFFFF9966),
                  decoration: InputDecoration(
                    hintText: placeholder,
                    hintStyle: const TextStyle(
                      color: Color(0xFF616161),
                      fontSize: 15,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    counterText: '',
                    prefixIcon: prefixWidget,
                    prefixIconConstraints: prefixWidget != null
                        ? const BoxConstraints(minWidth: 0, minHeight: 0)
                        : null,
                    suffixIcon: suffixIcon,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

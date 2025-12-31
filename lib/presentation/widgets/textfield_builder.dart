import 'package:flutter/material.dart';

class TextFieldBuilder extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const TextFieldBuilder({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54),
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

class ObscureTextFieldBuilder extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const ObscureTextFieldBuilder({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  State<ObscureTextFieldBuilder> createState() =>
      _ObscureTextFieldBuilderState();
}

class _ObscureTextFieldBuilderState extends State<ObscureTextFieldBuilder> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextField(
        obscureText: isObscure,
        controller: widget.controller,
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: const TextStyle(color: Colors.black54),
          hintText: widget.label,
          suffixIcon: IconButton(
            onPressed: () {
              isObscure = !isObscure;
              setState(() {});
            },
            icon: isObscure
                ? const Icon(Icons.visibility_off_rounded)
                : const Icon(Icons.visibility_rounded),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

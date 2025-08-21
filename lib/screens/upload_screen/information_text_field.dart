import 'package:flutter/material.dart';

class InformationTextField extends StatefulWidget {
  const InformationTextField({
    required this.hintText,
    this.lines = 1,
    required this.onChanged,
    this.validator,
    super.key,
  });

  final String hintText;
  final int lines;
  final ValueChanged<String> onChanged;
  final String? Function(String?)? validator;

  @override
  State<InformationTextField> createState() => _InformationTextFieldState();
}

class _InformationTextFieldState extends State<InformationTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: (60 * widget.lines).toDouble(),
      child: TextFormField(
        onChanged: widget.onChanged,
        validator: widget.validator,
        minLines: 1,
        maxLines: widget.lines,
        style: TextStyle(fontSize: 18),
        textAlignVertical: TextAlignVertical.bottom,
        decoration: InputDecoration(
          hintText: widget.hintText,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.blue),
            borderRadius: BorderRadius.circular(6),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.red),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.red),
            borderRadius: BorderRadius.circular(6),
          ),
          filled: true,
          fillColor: Colors.grey[200],
          errorStyle: TextStyle(height: 0), // hides text but keeps height
          helperText: " ",
        ),
      ),
    );
  }
}

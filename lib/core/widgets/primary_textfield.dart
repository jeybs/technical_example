import 'package:flutter/material.dart';

/// Resuable text field widget
class PrimaryTextfield extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onChange;
  final String label;
  final bool obscureText;

  const PrimaryTextfield({
    super.key,
    required this.controller,
    required this.onChange,
    required this.label,
    this.obscureText = false
  });

  @override
  State<PrimaryTextfield> createState() => _PrimaryTextfieldState();
}

class _PrimaryTextfieldState extends State<PrimaryTextfield> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1.0,
        ),
      ),
      child: Column(
        children: [
          TextFormField(
            controller: widget.controller,
            obscureText: widget.obscureText,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              labelText: widget.label,
              labelStyle: TextStyle(fontSize: 14.0, color: Colors.grey[700]!),
              counterText: "",
            ),
            onChanged: (value) {
              widget.onChange(value);
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({
    super.key,
    required TextEditingController contentTEController,
  }) : _contentTEController = contentTEController;

  final TextEditingController _contentTEController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _contentTEController,
      decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey)
          )
      ),
      validator: (String?value) {
        if (value?.isEmpty ?? true) {
          return 'Enter Content';
        }
        return null;
      },
    );
  }
}
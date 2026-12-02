import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

/// Simple styled text field for search / filter inputs.
class CommonTextField extends StatelessWidget {
  const CommonTextField({super.key, required this.hint, required this.onChanged, this.icon = Iconsax.search_normal, this.controller});
  final String hint;
  final ValueChanged<String> onChanged;
  final IconData icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon)),
    );
  }
}

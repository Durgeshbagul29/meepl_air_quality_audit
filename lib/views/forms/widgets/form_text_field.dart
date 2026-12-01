import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:meepl_air_quality_audit/utils/validators/validators.dart';

/// Text field that owns (and disposes) its controller and writes through
/// [onChanged]. External changes to [initialValue] are synced in.
class FormTextField extends StatefulWidget {
  const FormTextField({
    super.key,
    required this.label,
    required this.onChanged,
    this.initialValue = '',
    this.hint,
    this.keyboardType,
    this.maxLines = 1,
    this.minLines,
    this.prefixText,
    this.suffixText,
    this.required = false,
    this.enabled = true,
    this.inputFormatters,
    this.validator,
    this.textAlign = TextAlign.start,
  });

  /// Numeric (decimal) field.
  const FormTextField.numeric({
    super.key,
    required this.label,
    required this.onChanged,
    this.initialValue = '',
    this.hint,
    this.suffixText,
    this.required = false,
    this.enabled = true,
    this.validator = Validators.number,
    this.textAlign = TextAlign.start,
  })  : keyboardType = const TextInputType.numberWithOptions(decimal: true, signed: true),
        maxLines = 1,
        minLines = null,
        prefixText = null,
        inputFormatters = null;

  final String label;
  final ValueChanged<String> onChanged;
  final String initialValue;
  final String? hint;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? minLines;
  final String? prefixText;
  final String? suffixText;
  final bool required;
  final bool enabled;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final TextAlign textAlign;

  @override
  State<FormTextField> createState() => _FormTextFieldState();
}

class _FormTextFieldState extends State<FormTextField> {
  late final TextEditingController _c = TextEditingController(text: widget.initialValue);

  @override
  void didUpdateWidget(covariant FormTextField old) {
    super.didUpdateWidget(old);
    if (widget.initialValue != old.initialValue && widget.initialValue != _c.text) {
      _c.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formatters = widget.inputFormatters ??
        (widget.keyboardType != null && widget.keyboardType!.decimal == true ? Validators.decimal : null);
    return TextFormField(
      controller: _c,
      enabled: widget.enabled,
      keyboardType: widget.keyboardType,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      textAlign: widget.textAlign,
      inputFormatters: formatters,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textCapitalization: widget.maxLines > 1 ? TextCapitalization.sentences : TextCapitalization.none,
      decoration: InputDecoration(
        labelText: widget.required ? '${widget.label} *' : widget.label,
        hintText: widget.hint,
        prefixText: widget.prefixText,
        suffixText: widget.suffixText,
        alignLabelWithHint: widget.maxLines > 1,
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
      validator: (v) {
        if (widget.required && (v == null || v.trim().isEmpty)) return 'Required';
        return widget.validator?.call(v);
      },
      onChanged: widget.onChanged,
    );
  }
}

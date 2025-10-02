import 'package:flutter/material.dart';

class CustomFieldLine extends StatefulWidget {
  const CustomFieldLine({
    required this.hint,
    required this.label,
    super.key,
    this.onChanged,
    this.initialValue,
    this.keyboardType,
    this.validator,
    this.isSecure = false,
  });

  final String hint;
  final String label;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? initialValue;
  final TextInputType? keyboardType;
  final bool isSecure;

  @override
  State<CustomFieldLine> createState() => _CustomFieldLineState();
}

class _CustomFieldLineState extends State<CustomFieldLine> {
  TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.initialValue != null) {
      textEditingController = TextEditingController(text: widget.initialValue);
    }

    return FormField<String>(
      initialValue: widget.initialValue,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator,
      builder: (state) {
        if (widget.initialValue != null) {
          if (widget.validator != null) {
            state.setValue(widget.initialValue);
            state.validate();
          }
          if (widget.onChanged != null) widget.onChanged!(state.value ?? '');
        }
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.label,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 83, 83, 83),
                    ),
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    readOnly: widget.isSecure,
                    textAlign: TextAlign.right,
                    controller: textEditingController,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: widget.hint,
                    ),
                    onChanged: (value) {
                      if (widget.validator != null) {
                        state.didChange(value);
                        state.validate();
                      }
                      if (widget.onChanged != null) widget.onChanged!(value);
                    },
                  ),
                ),
              ],
            ),
            const Divider(),
          ],
        );
      },
    );
  }
}

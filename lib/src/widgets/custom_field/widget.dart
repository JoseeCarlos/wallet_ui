import 'package:flutter/material.dart';

class CustomField extends StatefulWidget {
  CustomField({
    required this.icon,
    required this.hint,
    required this.whiteBackground,
    this.obscureText = false,
    this.enabled = true,
    this.initialValue,
    this.suffix,
    this.keyboardType,
    this.validator,
    super.key,
    this.onChanged,
  });

  final void Function(String)? onChanged;
  final String? initialValue;
  final String? Function(String?)? validator;
  final IconData icon;
  final String hint;
  final bool obscureText;
  final bool whiteBackground;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final bool enabled;

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  TextEditingController textEditingController = TextEditingController();
  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController(text: widget.initialValue);
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      enabled: widget.enabled,
      initialValue: widget.initialValue,
      //autovalidateMode: AutovalidateMode.onUserInteraction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator,
      builder: (state) {
        if (widget.initialValue != null) {
          if (widget.validator != null) {
            //state.didChange(state.value);
            state.validate();
          }
          if (widget.onChanged != null) widget.onChanged!(state.value ?? '');
        }
        return Container(
          decoration: widget.whiteBackground
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 32,
                      color: Colors.black12,
                      offset: Offset(0, 4),
                    ),
                  ],
                )
              : null,
          child: TextField(
            enabled: widget.enabled,
            controller: textEditingController,
            obscureText: widget.obscureText,
            cursorColor: widget.whiteBackground ? Colors.black : Colors.white,
            keyboardType: widget.keyboardType,
            style: TextStyle(
              fontSize: 13,
              color: widget.whiteBackground ? Colors.black : Colors.white,
            ),
            decoration: InputDecoration(
              filled: true,
              contentPadding: EdgeInsets.zero,
              fillColor: widget.whiteBackground
                  ? Colors.white
                  : Colors.grey.withOpacity(.3),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              prefixIcon: Icon(
                widget.icon,
                color: widget.whiteBackground ? Colors.black : Colors.white,
              ),
              suffixIcon: widget.suffix,
              hintText: widget.hint,
              hintStyle: TextStyle(
                color: widget.whiteBackground ? Colors.black : Colors.white,
              ),
            ),
            onChanged: (value) {
              if (widget.validator != null) {
                state.didChange(value);
                state.validate();
              }
              if (widget.onChanged != null) widget.onChanged!(value);
            },
          ),
        );
      },
    );
  }
}

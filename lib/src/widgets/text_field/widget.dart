import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldCustom extends StatefulWidget {
  TextFieldCustom({
    required this.hint,
    required this.icon,
    super.key,
    this.onChanged,
    this.initialValue,
    this.keyboardType,
    this.validator,
    this.isPassword = false,
    this.isCopy = false,
    this.isEnabled = true,
    this.private = true,
    this.textEditingController,
    this.inputFormatters = const [],
  });

  final String hint;
  final Icon icon;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? initialValue;
  final bool isPassword;
  final bool isCopy;
  final bool isEnabled;
  final TextInputType? keyboardType;
  final bool private;
  late TextEditingController? textEditingController;
  final List<TextInputFormatter> inputFormatters;

  @override
  State<TextFieldCustom> createState() => _TextFieldCustomState();
}

class _TextFieldCustomState extends State<TextFieldCustom> {
  //TextEditingController textEditingController = TextEditingController();
  bool _obscureText = false;

  bool quantityFocused = false;
  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    widget.textEditingController ??= TextEditingController();
  }

  @override
  void dispose() {
    widget.textEditingController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.initialValue != null && !quantityFocused) {
      widget.textEditingController =
          TextEditingController(text: widget.initialValue);
    }
    return Container(
      child: FormField<String>(
        initialValue: widget.initialValue,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: widget.validator,
        builder: (state) {
          if (!quantityFocused) {
            if (widget.initialValue != null) {
              state.setValue(widget.initialValue);
              if (widget.validator != null) {
                state.validate();
              }
              if (widget.onChanged != null) {
                widget.onChanged!(state.value ?? '');
              }
            }
          }
          return FocusScope(
            onFocusChange: (value) {
              setState(() => quantityFocused = value);
              // controller.text = quantity.toStringAsFixed(3);
            },
            child: TextFormField(
              cursorColor: Colors.white,
              readOnly: !widget.isEnabled,
              inputFormatters: widget.inputFormatters,
              style: const TextStyle(color: Colors.white),
              keyboardType: widget.keyboardType,
              obscureText: _obscureText,
              controller: widget.textEditingController,
              decoration: _decoration(),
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
      ),
    );
  }

  IconButton _password() {
    return IconButton(
      icon: Icon(
        _obscureText ? Icons.visibility : Icons.visibility_off,
        color: const Color.fromARGB(255, 199, 198, 198),
      ),
      onPressed: () {
        setState(() {
          _obscureText = !_obscureText;
        });
      },
    );
  }

  IconButton _copy() {
    return IconButton(
      onPressed: () async {
        await Clipboard.setData(
          ClipboardData(text: widget.textEditingController!.value.text),
        );
        log(widget.textEditingController!.value.text);
      },
      icon: const Icon(
        Icons.copy_rounded,
        color: Colors.white,
      ),
    );
  }

  IconButton? _iconSuffix() {
    if (widget.isPassword && widget.private) {
      return _password();
    } else if (widget.isCopy) {
      return _copy();
    }
    return null;
  }

  InputDecoration _decoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color.fromARGB(255, 27, 34, 61),
      hintText: widget.hint,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
      prefixIcon: Icon(
        widget.icon.icon,
        color: const Color.fromARGB(255, 199, 198, 198),
      ),
      hintStyle: const TextStyle(color: Color.fromARGB(255, 187, 187, 187)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      suffixIcon: _iconSuffix(),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );
  }
}

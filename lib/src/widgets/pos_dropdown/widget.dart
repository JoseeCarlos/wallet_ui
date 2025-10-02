import 'package:wallet_ui/wallet_ui.dart';
import 'package:flutter/material.dart';

/// {@template pos_dropdown}
/// A [Widget] that renders a Dropdown Select.
/// {@endtemplate}
class PosDropdown extends StatefulWidget {
  /// {@macro pos_dropdown}
  const PosDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
    this.width,
    this.borderSide = const BorderSide(),
    super.key,
  });

  /// Current selected value of the dropdown, could be empty
  final String value;

  /// List of strings with the selectable values
  final List<DropdownItem> items;

  /// The callback to be invoked when another value selected
  final void Function(String?) onChanged;

  /// Should be null if no specific size
  final double? width;

  final BorderSide borderSide;

  @override
  State<PosDropdown> createState() => _PosDropdownState();
}

class _PosDropdownState extends State<PosDropdown> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: 50,
      child: InputDecorator(
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.fromLTRB(10, 10, 5, 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: widget.borderSide,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            isDense: true,
            onChanged: (value) {
              widget.onChanged(value);
              FocusScope.of(context).nextFocus();
            },
            value: widget.value.isNotEmpty ? widget.value : null,
            style: const TextStyle(
              color: Colors.black,
              overflow: TextOverflow.ellipsis,
            ),
            icon: const Icon(
              Icons.arrow_drop_down,
            ),
            iconSize: 20,
            hint: const Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Seleccionar',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
            items: widget.items.map((item) {
              return DropdownMenuItem<String>(
                value: item.value,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    item.text,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

class MultidropdownFilter extends StatefulWidget {
  const MultidropdownFilter({
    required this.controller,
    required this.items,
    required this.name,
    super.key,
  });

  final MultiSelectController<String> controller;
  final List<String> items;
  final String name;
  @override
  State<MultidropdownFilter> createState() => _MultidropdownFilterState();
}

class _MultidropdownFilterState extends State<MultidropdownFilter> {
  @override
  Widget build(BuildContext context) {
    return MultiDropdown<String>(
      controller: widget.controller,
      items:
          widget.items.map((element) {
            return DropdownItem(label: element, value: element);
          }).toList(),

      searchEnabled: true,
      chipDecoration: ChipDecoration(
        backgroundColor: Color.fromRGBO(12, 74, 255, 1).withOpacity(0.5),
        wrap: true,
        labelStyle: const TextStyle(color: Colors.white),
      ),
      fieldDecoration: FieldDecoration(
        hintText: "Search for ${widget.name} ...",
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 0, color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(10),
        ),

        backgroundColor: Colors.grey[200],
      ),
      dropdownItemDecoration: DropdownItemDecoration(
        selectedIcon: Icon(Icons.check_box, color: Colors.green),
      ),
    );
  }
}

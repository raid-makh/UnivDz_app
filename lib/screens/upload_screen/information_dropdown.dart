import 'package:flutter/material.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

class InformationDropdown extends StatefulWidget {
  const InformationDropdown({
    required this.hintText,
    required this.controller,
    required this.items,
    super.key,
  });

  final MultiSelectController<String> controller;
  final List<String> items;

  final String hintText;

  @override
  State<InformationDropdown> createState() => _InformationDropdownState();
}

class _InformationDropdownState extends State<InformationDropdown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 60,
      child: MultiDropdown<String>(
        validator: (selectedItems) {
          if (selectedItems == null || selectedItems.isEmpty) {
            return "Please choose an option";
          }
          return null;
        },

        singleSelect: true,
        controller: widget.controller,
        items:
            widget.items.map((element) {
              return DropdownItem(label: element, value: element);
            }).toList(),

        searchEnabled: true,
        fieldDecoration: FieldDecoration(
          hintText: widget.hintText,
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.blue),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0, color: Colors.red),
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.grey[200],
        ),
        dropdownItemDecoration: DropdownItemDecoration(
          selectedIcon: Icon(Icons.check_box, color: Colors.green),
        ),
      ),
    );
  }
}

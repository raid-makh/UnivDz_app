import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:univdz/models/material_class.dart';
import 'package:univdz/screens/profile/setting_card.dart';
import 'package:univdz/screens/upload_screen/information_dropdown.dart';
import 'package:univdz/screens/upload_screen/information_text_field.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:file_picker/file_picker.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _UploadFormGlobalKey = GlobalKey<FormState>();
  String _title = '';
  String? _description = null;
  String _selectedType = '';
  final MultiSelectController<String> _UniversityFilterController =
      MultiSelectController();
  final MultiSelectController<String> _ModuleFilterController =
      MultiSelectController();
  final MultiSelectController<String> _YearFilterController =
      MultiSelectController();
  final MultiSelectController<String> _FacultyFilterController =
      MultiSelectController();

  final MultiSelectController<String> _AcademicLevelFilterController =
      MultiSelectController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Upload a Material"),
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _UploadFormGlobalKey,
          child: Column(
            children: [
              SettingCard(
                title: "",
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        "Please ensure your content complies with app regulations. Resources will be reviewed before publication.",
                      ),
                    ),
                  ],
                ),
              ),
              SettingCard(
                title: "General Information",
                child: Padding(
                  padding: EdgeInsetsGeometry.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Titre",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationTextField(
                        hintText: "Eg. Algebra - Final Exam",
                        onChanged: (value) {
                          setState(() {
                            _title = value;
                          });
                        },
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.length < 5) {
                            return "Enter a title has more than 5 character length";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Description (optional)",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationTextField(
                        hintText:
                            "Describe briefly the content of the material ...",
                        lines: 2,
                        onChanged: (value) {
                          _description = value == null ? null : value;
                        },
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Type of Material",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        items: [
                          DropdownMenuItem(
                            value: "Book",
                            child: Row(
                              children: [
                                Icon(Icons.book_outlined),
                                Text("Book"),
                              ],
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedType = value!;
                          });
                        },
                        validator:
                            (value) =>
                                value == null ? "Please select a type" : null,

                        decoration: InputDecoration(
                          hintText: "Select a Type",
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[200]!,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[200]!,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
              SettingCard(
                title: "Academic Details",
                child: Padding(
                  padding: EdgeInsetsGeometry.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "University",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationDropdown(
                        hintText: "Select the University",
                        items: ["USTHB", "ENSIA"],
                        controller: _UniversityFilterController,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Module",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),

                      InformationDropdown(
                        hintText: "Eg. Analysis, Algebra, ...",
                        controller: _ModuleFilterController,
                        items: ["Analysis", 'CS', 'Biology'],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Academic Level",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationDropdown(
                        hintText: "Eg. License, Master",
                        controller: _AcademicLevelFilterController,
                        items: ["L1", 'Master 1', 'Doctrat'],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Year",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationDropdown(
                        hintText: "Eg. 2022, 2023, ...",
                        controller: _YearFilterController,
                        items: ["2022", '2020', '2024'],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Faculty",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 6),
                      InformationDropdown(
                        hintText: "Eg. Medecine, ST",
                        controller: _FacultyFilterController,
                        items: ["ST", 'Mathematics', 'Biology'],
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
              SettingCard(
                title: "Files",
                child: Padding(
                  padding: EdgeInsetsGeometry.all(10),
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 350,
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          radius: Radius.circular(8),
                          dashPattern: [6, 3],
                          color: Colors.grey[400]!,
                        ),
                        child: Container(
                          child: Column(
                            children: [
                              Icon(Icons.upload_outlined),
                              Text("Cliquez ou glissez vos fichiers ici"),
                              Text("PDF, DOC, PPT, Images(JPEG, PNG, GIF)"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 52,
                width: 380,
                child: FilledButton(
                  onPressed: () {
                    if (_UploadFormGlobalKey.currentState!.validate()) {
                      _UploadFormGlobalKey.currentState!.save();
                    }
                    print(
                      MaterialClass(
                        id: 2,
                        name: _title,
                        university:
                            _UniversityFilterController.selectedItems[0].value,
                        module: _ModuleFilterController.selectedItems[0].value,
                        academic_lvl:
                            _AcademicLevelFilterController
                                .selectedItems[0]
                                .value,
                        faculty:
                            _FacultyFilterController.selectedItems[0].value,
                        year: _YearFilterController.selectedItems[0].value,
                        type: _selectedType,
                        views: 45,
                        saves: 234,
                      ),
                    );
                  },
                  child: Text("Upload", style: TextStyle(fontSize: 18)),
                  style: FilledButton.styleFrom(
                    backgroundColor: Color.fromRGBO(12, 74, 255, 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

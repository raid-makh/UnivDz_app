import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:univdz/models/bottom_nav_bar.dart';
import 'package:univdz/screens/classements/classements.dart';
import 'package:univdz/screens/library/multidropdown_filter.dart';
import 'package:univdz/screens/library/new_card.dart';
import 'package:univdz/screens/login/login_page.dart';
import 'package:univdz/screens/profile/profile.dart';
import 'package:univdz/screens/upload_screen/upload_screen.dart';
import '../../models/material_class.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

class NewLibrary extends StatefulWidget {
  const NewLibrary({super.key});

  @override
  State<NewLibrary> createState() => _NewLibraryState();
}

class _NewLibraryState extends State<NewLibrary> {
  final MultiSelectController<String> _UniversityFilterController =
      MultiSelectController();
  final MultiSelectController<String> _ModuleFilterController =
      MultiSelectController();
  final MultiSelectController<String> _YearFilterController =
      MultiSelectController();
  final MultiSelectController<String> _TypeFilterController =
      MultiSelectController();

  final List<MaterialClass> allMaterials = [
    MaterialClass(
      id: 2,
      description: "Exam",
      name: "Analysis",
      university: "Ensia",
      module: "Analysis",
      academic_lvl: "L2",
      year: "2022",
      faculty: "Biology",
      type: "Exam",
      views: 2421,
      saves: 23,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu_rounded, color: Colors.white),
        title: Text("UnivDZ", style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromRGBO(12, 74, 255, 1).withOpacity(1),
      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 15),
          Container(
            width: 380,
            height: 40,
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 0, color: Colors.grey[200]!),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 0, color: Colors.grey[200]!),
                  borderRadius: BorderRadius.circular(50),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          SizedBox(height: 8),
          Container(
            width: 380,
            height: 50,
            child: MultidropdownFilter(
              controller: _UniversityFilterController,
              items: [
                "ENSIA",
                "ESI",
                "USTHB",
                "AA",
                'BB',
                'CC',
                'DD',
                'EE',
                'FF',
                'GG',
                "HH",
                "II",
                "LL",
                'OO',
                'PP',
                'WW',
              ],
              name: 'university',
            ),
          ),

          SizedBox(height: 5),
          Divider(thickness: 2, color: Colors.grey),
          Row(
            children: [
              SizedBox(width: 8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(4),
                  ),
                ),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) {
                      return DraggableScrollableSheet(
                        expand: false,
                        initialChildSize: 0.4,
                        maxChildSize: 0.4,
                        minChildSize: 0.4,
                        builder: (context, scrollController) {
                          return SingleChildScrollView(
                            controller: scrollController,
                            child: Padding(
                              padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 25,
                                vertical: 15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Type of Material",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 18,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  MultidropdownFilter(
                                    controller: _TypeFilterController,
                                    items: ["Exam", 'Course', 'Assignment'],
                                    name: 'type',
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "Year",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 18,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  MultidropdownFilter(
                                    controller: _YearFilterController,
                                    items: ["2022", '2015', '2023'],
                                    name: 'year',
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "Module",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 18,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  MultidropdownFilter(
                                    controller: _ModuleFilterController,
                                    items: ["Analysis", 'Algebra', 'Python'],
                                    name: 'module',
                                  ),
                                  SizedBox(height: 15),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.filter_list, color: Colors.black),
                    SizedBox(width: 3),
                    Text("Filters", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
            ],
          ),
          Divider(thickness: 2, color: Colors.grey),
          Expanded(
            child: ListView.builder(
              itemCount: allMaterials.length,
              itemBuilder: (_, index) {
                return MaterialCard(material: allMaterials[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UploadScreen()),
          );
        },
        backgroundColor: Color.fromRGBO(12, 74, 255, 1),
        child: Icon(Icons.upload_outlined, color: Colors.white),
      ),
    );
  }
}

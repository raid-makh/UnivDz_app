import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:univdz/models/material_class.dart';

class MaterialsStore extends ChangeNotifier {
  final List<MaterialClass> allMaterials = [];
}

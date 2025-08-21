class MaterialClass {
  final int id;
  final String name;
  final String? description;
  final String university;
  final String module;
  final String academic_lvl;
  final String faculty;
  final String year;
  final String type;
  final int views;
  final int saves;

  MaterialClass({
    required this.id,
    required this.name,
    this.description,
    required this.university,
    required this.module,
    required this.academic_lvl,
    required this.faculty,
    required this.year,
    required this.type,
    required this.views,
    required this.saves,
  });
  @override
  String toString() {
    return '''
MaterialClass(
  id: $id,
  name: $name,
  description: ${description ?? "No description"},
  university: $university,
  module: $module,
  academic_lvl: $academic_lvl,
  faculty: $faculty,
  year: $year,
  views: $views,
  saves: $saves
)''';
  }
}

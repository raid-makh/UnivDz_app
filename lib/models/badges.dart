import 'package:flutter/material.dart';

class b {
  const b({required this.name, required this.color, required this.icon});
  final String name;
  final Color color;
  final String icon;
}

class BadgeCard extends StatelessWidget {
  List<b> allBadges = [
    b(name: "First Upload", color: Colors.blue, icon: "logo.jpg"),
  ];
  BadgeCard({required this.badge, super.key});
  final b badge;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(6),
        child: Row(
          children: [
            Image.asset("assets/images/${this.badge.icon}", width: 15),
            Text(this.badge.name),
          ],
        ),
      ),
      color: this.badge.color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // Circular border
        side: BorderSide(
          color: this.badge.color, // Border color
          width: 2, // Border width
        ),
      ),
    );
  }
}

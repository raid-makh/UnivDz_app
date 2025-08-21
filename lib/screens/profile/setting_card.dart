import 'package:flutter/material.dart';
import '../../models/badges.dart';

class SettingCard extends StatelessWidget {
  const SettingCard({required this.title, required this.child, super.key});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      //Badges obtenus
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            this.title,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          this.child,
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AccountSettingCard extends StatefulWidget {
  const AccountSettingCard({
    required this.icon,
    required this.title,
    super.key,
  });
  final IconData icon;
  final String title;

  @override
  State<AccountSettingCard> createState() => _AccountSettingCardState();
}

class _AccountSettingCardState extends State<AccountSettingCard> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(widget.icon),
        Text(widget.title),
        Expanded(child: SizedBox()),
        Icon(Icons.arrow_forward_ios),
      ],
    );
  }
}

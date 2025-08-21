import 'package:flutter/material.dart';
import 'package:univdz/models/badges.dart';
import 'package:univdz/models/bottom_nav_bar.dart';
import 'package:univdz/screens/profile/account_setting_card.dart';
import 'package:univdz/screens/profile/setting_card.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.black,
            backgroundImage: AssetImage("assets/images/student_inverted.png"),
          ),
          SizedBox(height: 8),
          Text("Student Name"),
          SettingCard(
            title: "Badge Obtenus",
            child: Row(
              children: [
                BadgeCard(
                  badge: b(
                    name: "First Upload",
                    color: Colors.blue,
                    icon: "logo.jpg",
                  ),
                ),
              ],
            ),
          ),
          SettingCard(
            title: "Statistics",
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("127", style: TextStyle(fontSize: 30)),
                    Text(
                      "Uploads",
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text("43", style: TextStyle(fontSize: 30)),
                    Text(
                      "Favoris",
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SettingCard(
            title: "Account Settings",
            child: Column(
              children: [
                SizedBox(height: 10),
                AccountSettingCard(
                  icon: Icons.person_outline,
                  title: "Edit Profile",
                ),
                SizedBox(height: 8),
                AccountSettingCard(
                  icon: Icons.notifications_outlined,
                  title: "Notifications",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:univdz/models/bottom_nav_bar.dart';
import 'package:univdz/screens/classements/rank_class.dart';
import 'package:univdz/screens/classements/ranking_card.dart';

class Leaderboard extends StatefulWidget {
  const Leaderboard({super.key});

  @override
  State<Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  List<RankClass> ranking = [
    RankClass(rank: 1, name: "Raid Makhloufi", points: 4900, num_materials: 22),
    RankClass(
      rank: 2,
      name: "Mohammed Khoussi",
      points: 4860,
      num_materials: 30,
    ),
    RankClass(rank: 3, name: "Lokman Khouni", points: 4579, num_materials: 67),
    RankClass(rank: 4, name: "Ahmed Mahrez", points: 3989, num_materials: 34),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("UnivDz"),
        backgroundColor: Color.fromRGBO(12, 74, 255, 1),
      ),
      body: Column(
        children: [
          Text("Discover the best contributors and resources"),

          Row(children: [Text("Your position")]),
          Container(
            height: 400, // adjust height as you like
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Complete Ranking",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: ranking.length,
                    itemBuilder: (context, index) {
                      return RankingCard(user: ranking[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:univdz/screens/classements/rank_class.dart';

class RankingCard extends StatefulWidget {
  RankingCard({required this.user, super.key});

  final RankClass user;

  @override
  State<RankingCard> createState() => _RankingCardState();
}

class _RankingCardState extends State<RankingCard> {
  Color _backgroundColor = Colors.white;
  Widget choose_icon() {
    if (widget.user.rank == 1) {
      return Image.asset("assets/images/first_place.png", width: 50);
    } else if (widget.user.rank == 2) {
      return Image.asset("assets/images/second_place.png", width: 50);
    } else if (widget.user.rank == 3) {
      return Image.asset("assets/images/third_place.png", width: 50);
    }
    return Container(width: 50, height: 50, child: Text("${widget.user.rank}"));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() {
          _backgroundColor = Colors.grey[200]!;
        });
      },
      onTapUp: (details) {
        setState(() {
          _backgroundColor = Colors.white;
        });
      },
      onTapCancel: () {
        setState(() {
          _backgroundColor = Colors.white;
        });
      },
      child: Card(
        shadowColor: Colors.transparent,
        color: _backgroundColor,
        child: Row(
          children: [
            choose_icon(),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Name"),

                Row(
                  children: [
                    Text("8999 pts"),
                    SizedBox(width: 20),
                    Text('49 material'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

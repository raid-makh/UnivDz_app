import 'package:flutter/material.dart';
import 'package:univdz/models/material_class.dart';

class MaterialCard extends StatefulWidget {
  const MaterialCard({required this.material, super.key});

  final MaterialClass material;

  @override
  State<MaterialCard> createState() => _MaterialCardState();
}

class _MaterialCardState extends State<MaterialCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 5,
      shadowColor: Color.fromRGBO(12, 74, 255, 1),
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                "assets/images/logo.jpg",
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("Livre"),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.favorite_border),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),

          Padding(
            padding: EdgeInsets.only(left: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.material.name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.menu_book,
                      color: Colors.grey[500],
                      weight: 0.1,
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Text(
                      "${widget.material.module}",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: Colors.grey[500],
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Text(
                      "${widget.material.year}",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "-",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "${widget.material.university}",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              OutlinedButton(
                style: ButtonStyle(),
                onPressed: () {},
                child: Container(
                  width: 140,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.remove_red_eye_outlined,
                        color: Color.fromRGBO(12, 74, 255, 1),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "View",
                        style: TextStyle(color: Color.fromRGBO(12, 74, 255, 1)),
                      ),
                    ],
                  ),
                ),
              ),
              FilledButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    const Color.fromRGBO(12, 74, 255, 1),
                  ),
                ),
                onPressed: () {},
                child: Container(
                  width: 140,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.file_download),
                      SizedBox(width: 6),
                      Text("${widget.material.saves}"),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}

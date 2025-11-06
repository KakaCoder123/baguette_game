import 'package:flutter/material.dart';

class InfoTileWidgets extends StatefulWidget {
  final String icon;
  final String text;

  const InfoTileWidgets({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  State<InfoTileWidgets> createState() => _InfoTileWidgetsState();
}

class _InfoTileWidgetsState extends State<InfoTileWidgets> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.4,
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/assets/images/title_bg.png"),
            fit: BoxFit.contain,
          )
      ),
      child: Row(
        children: [
          Image.asset(widget.icon, width: MediaQuery.of(context).size.width * 0.07 , fit: BoxFit.contain,),
          SizedBox(width: 5,),
          Text(widget.text, style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.of(context).size.width * 0.06,
          ),)
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:preparation/Widgets/info_tile_widgets.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset("lib/assets/images/bottom_bg.png"),
          ),
          Positioned(
              bottom: -2,
              left: 0,
              right: 0,
              child: Image.asset("lib/assets/images/bottom_bg.png")
          ),
          Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Image.asset("lib/assets/images/bottom_bg.png")
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoTileWidgets(icon: "lib/assets/images/board.png", text: "1000"),
                    SizedBox(height: size.height * 0.005,),
                    InfoTileWidgets(icon: "lib/assets/images/life.png", text: "3"),

                    ////////////////// T I M E ////////////////////
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.02,
                        vertical: size.height * 0.005,
                      ),
                      child: Text("Time:  00:10 ", style: TextStyle(
                        color: Colors.black,
                        fontSize: size.width * 0.07,
                        fontWeight: FontWeight.bold
                      ),),
                    )

                  ],
                ),

                IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.pause),
                    iconSize: size.width * 0.12,
                ),
              ],
            ),
          )

        ],
      )
    );
  }
}

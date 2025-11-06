import 'package:flutter/material.dart';
import 'package:preparation/data/player_data.dart';
import 'package:preparation/pages/game_page.dart';
import 'package:preparation/pages/rankings_page.dart';

class PlayerNamePage extends StatefulWidget {
  const PlayerNamePage({super.key});

  @override
  State<PlayerNamePage> createState() => _PlayerNamePageState();
}

class _PlayerNamePageState extends State<PlayerNamePage> {
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset("lib/assets/images/bottom_bg.png"),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset("lib/assets/images/bottom_bg.png"),
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.08),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Center(
                  child: Text("Player Name",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.1,
                        fontWeight: FontWeight.bold
                    ),),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.08,
                  ),
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.black,
                            width: 5,
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Colors.black,
                          width: 5,
                        )
                      ),
                      hintText: "Input your name",
                      hintStyle: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.04,
                        color: Colors.grey[600],
                      )
                    ),
                  ),
                ),

                ElevatedButton(
                    onPressed: (){
                      playerName = nameController.text;
                      Navigator.push(context, MaterialPageRoute(builder: (context) => GamePage()  ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.09,
                        vertical: MediaQuery.of(context).size.width * 0.004,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                    child: Text(" Start ",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.08,
                          color: Colors.white,

                      ),),
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:preparation/pages/player_name_page.dart';

class DemandsPages extends StatelessWidget {
  const DemandsPages({super.key});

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
                  child: Text("French dessert collector",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.1,
                        fontWeight: FontWeight.bold
                    ),),
                ),

                TextButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PlayerNamePage() ));
                    }, 
                    child: Text("- Game Start -",
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.08,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                      ),)
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}

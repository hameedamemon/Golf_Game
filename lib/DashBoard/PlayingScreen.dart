import 'package:flutter/material.dart';
import 'package:golf_game_app/UserDetail/UserDetailPlaying.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashboardPgReusable.dart';

class PlayingScreen extends StatefulWidget {
  const PlayingScreen({super.key});

  @override
  State<PlayingScreen> createState() => _PlayingScreenState();
}

class _PlayingScreenState extends State<PlayingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: DashBoardReusablePage(context,
            appBarText: "Playing",
            traillingText: "Playing",
            traillingIcon: Icons.sports_golf_outlined,
            traillingContainerColor: lightblue,
              traillingIconColor:primaryGreen,
            traillingTextColor:primaryGreen,
             onTapped: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => UserDetailPlaying(),));
            }
            ));
  }
}
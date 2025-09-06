import 'package:flutter/material.dart';
import 'package:golf_game_app/DashBoard/Dashboard.dart';
import 'package:golf_game_app/UserDetail/UserDetailTakeOff.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashboardPgReusable.dart';

class TakeOffscreen extends StatefulWidget {
  const TakeOffscreen({super.key});

  @override
  State<TakeOffscreen> createState() => _TakeOffscreenState();
}

class _TakeOffscreenState extends State<TakeOffscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: DashBoardReusablePage(context,
            appBarText: "Take off",
            traillingText: "Take off",
            traillingIcon: Icons.directions_outlined,
            traillingContainerColor: fieldFill,
              traillingIconColor:grayText,
            traillingTextColor:grayText,
            onTapped: (){
            }
            ));
  }
}

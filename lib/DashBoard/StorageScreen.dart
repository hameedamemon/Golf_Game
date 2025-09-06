import 'package:flutter/material.dart';
import 'package:golf_game_app/UserDetail/UserDetailsReusePG.dart';
import 'package:golf_game_app/UserDetail/userDetailStorage.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashboardPgReusable.dart';

class StorageScreen extends StatefulWidget {
  const StorageScreen({super.key});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  @override
  Widget build(BuildContext context) {
       return Scaffold(
        body: DashBoardReusablePage(context,
        
            appBarText: "Storage",
            traillingText: "12 days",
            traillingIcon: Icons.hourglass_bottom_outlined,
            traillingContainerColor: lightpink,
              traillingIconColor:orange,
            traillingTextColor:orange,
            onTapped: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => UserDetailStorage(),));
            }
            ));
  }
}
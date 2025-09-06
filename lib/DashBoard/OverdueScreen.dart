import 'package:flutter/material.dart';
import 'package:golf_game_app/UserDetail/UserDetailOverdue.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashboardPgReusable.dart';

class OverdueScreen extends StatefulWidget {
  const OverdueScreen({super.key});

  @override
  State<OverdueScreen> createState() => _OverdueScreenState();
}

class _OverdueScreenState extends State<OverdueScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: DashBoardReusablePage(context,
            appBarText: "Overdue",
            traillingText: "overdue",
            traillingIcon: Icons.running_with_errors_outlined,
            traillingContainerColor:Colors.red.shade50,
            traillingIconColor:red,
            traillingTextColor:red,
             onTapped: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => UserDetailOverdue(),));
            }
            ));
  }
}
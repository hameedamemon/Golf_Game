import 'package:flutter/material.dart';
import 'package:golf_game_app/AddGolf/AddGolf.dart';
import 'package:golf_game_app/AddGolf/CustomerInfoCard.dart';
// import 'package:golf_game_app/AddGolf/CustomerInfoForm.dart';
import 'package:golf_game_app/DashBoard/Dashboard.dart';
import 'package:golf_game_app/DashBoard/HomePage.dart';
import 'package:golf_game_app/DashBoard/OverdueScreen.dart';
import 'package:golf_game_app/DashBoard/Searchpage.dart';
import 'package:golf_game_app/DashBoard/SettingPage/SettingsPage.dart';
import 'package:golf_game_app/DashBoard/StorageScreen.dart';
import 'package:golf_game_app/DashBoard/TakeOffScreen.dart';
import 'package:golf_game_app/ReusableWidgets/DashboardPgReusable.dart';
import 'package:golf_game_app/LoginScreens/ChangePassword.dart';
import 'package:golf_game_app/LoginScreens/LoginPage.dart';
import 'package:golf_game_app/LoginScreens/PrivacyPolicy.dart';
import 'package:golf_game_app/LoginScreens/SignUpPage.dart';
import 'package:golf_game_app/LoginScreens/TermsCondition.dart';
import 'package:golf_game_app/UserDetail/UserDetailsReusePG.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:AddGolf());
  }
}

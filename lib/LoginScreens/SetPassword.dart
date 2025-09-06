import 'package:flutter/material.dart';
import 'package:golf_game_app/DashBoard/Dashboard.dart';

import '../constant/colorCustomize.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';

class SetPasssword extends StatefulWidget {
  const SetPasssword({super.key});

  @override
  State<SetPasssword> createState() => _SetPassswordState();
}

class _SetPassswordState extends State<SetPasssword> {

  bool _obscurePassword = true;
  bool visibility=true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05, vertical: screenHeight * 0.1),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildText(screenWidth * 0.09,
              normalText: "Set Password",
              textcolor: appBlack,
              fontweight: FontWeight.bold,
              onTapped: () {}),
          buildText(screenWidth * 0.045,
              normalText: "Please set new password to continue.",
              textcolor: grayText,
              fontweight: FontWeight.w300,
              onTapped: () {}),
          SizedBox(height: screenHeight * 0.04),
          buildText(screenWidth * 0.045,
              normalText: "Enter your new password here.",
              textcolor: grayText,
              fontweight: FontWeight.w300,
              onTapped: () {}),
          
            SizedBox(height: screenHeight * 0.025),
            buildPasswordTextField(
              obscureText: _obscurePassword,
              onToggle: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
              SizedBox(height: screenHeight * 0.025),
            buildPasswordTextField(
              obscureText:visibility,
              onToggle: () {
                setState(() {
                  visibility = !visibility;
                });
              },
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
              SizedBox(height: screenHeight * 0.05),

             buildElevatedButton(
              BtnText: "Confirm",
              onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DashBoard(),));
              },
              height: screenHeight * 0.08,
              fontSize: screenWidth * 0.05,
              borderRadius: screenWidth * 0.03,
              backgroundColor: primaryGreen,
            ),
        ]),
      ),
    );
  }
}

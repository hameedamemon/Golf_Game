import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/LoginScreens/SetPassword.dart';

import '../constant/colorCustomize.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';

class OTPVerify extends StatefulWidget {
  const OTPVerify({super.key});

  @override
  State<OTPVerify> createState() => _OTPVerifyState();
}

class _OTPVerifyState extends State<OTPVerify> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05,vertical: screenHeight*0.15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          buildLogo('assets/vector.png', screenHeight * 0.35),

          SizedBox(height: screenHeight * 0.01),
          Align(alignment: Alignment.center,
            child: buildText(screenWidth * 0.08,
                normalText: "Verify Success",
                textcolor: appBlack,
                fontweight: FontWeight.bold,
                onTapped: () {}),
          ),
          Align(alignment: Alignment.center,
            child: buildText(screenWidth * 0.035,
                normalText: "Please set new password to continue",
                textcolor: grayText,
                fontweight: FontWeight.w300,
                onTapped: () {}),
          ),
          Align(alignment: Alignment.center,
            child: buildText(screenWidth * 0.04,
                normalText: "Next time will create",
                textcolor: primaryGreen,
                fontweight: FontWeight.w300,
                onTapped: () {}),
          ),
        
Padding(padding: EdgeInsets.all(screenHeight*0.1)),
          Align(alignment: Alignment.bottomCenter,
          
            child: buildElevatedButton(
              BtnText: "Continue",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SetPasssword(),
                    ));
              },
              height: screenHeight * 0.08,
              fontSize: screenWidth * 0.05,
              borderRadius: screenWidth * 0.03,
              backgroundColor: primaryGreen,
            ),
          ),
        ]),
      ),
    );
  }
}

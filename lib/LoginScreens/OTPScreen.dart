import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:golf_game_app/LoginScreens/OTPVerify.dart";
import "package:golf_game_app/constant/colorCustomize.dart";

import "../ReusableWidgets/GeneralWidgetsReusable.dart";

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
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
              normalText: "Sign Up",
              textcolor: appBlack,
              fontweight: FontWeight.bold,
              onTapped: () {}),
          buildText(screenWidth * 0.045,
              normalText: "Please type OTP to continue",
              textcolor: grayText,
              fontweight: FontWeight.w300,
              onTapped: () {}),
          SizedBox(height: screenHeight * 0.04),
          buildText(screenWidth * 0.045,
              normalText: "Enter your OTP code here",
              textcolor: grayText,
              fontweight: FontWeight.w300,
              onTapped: () {}),
          SizedBox(height: screenHeight * 0.04),
          OTPCodeBox(
              itemCount: 4,
              boxHeight: screenHeight * 0.13,
              boxWidth: screenWidth * 0.2,
              borderRadius: screenWidth * 0.05,
              borderColor: Colors.black),
          SizedBox(height: screenHeight * 0.04),
          buildElevatedButton(
            BtnText: "Verify OTP",
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OTPVerify(),
                  ));
            },
            height: screenHeight * 0.08,
            fontSize: screenWidth * 0.05,
            borderRadius: screenWidth * 0.03,
            backgroundColor: primaryGreen,
          ),
          SizedBox(height: screenHeight * 0.04),
          Align(
              alignment: Alignment.center,
              child: buildText(screenWidth * 0.035,
                  normalText: "I did not receive the code ",
                  textcolor: grayText,
                  fontweight: FontWeight.w300,
                  onTapped: () {})),
          SizedBox(height: screenHeight * 0.01),

                  Center(
  child: GestureDetector(
    onTap: () {
      // your action here
    },
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        buildText(
          screenWidth * 0.04,
          normalText: "Resend code ",
          textcolor: primaryGreen,
           fontweight: FontWeight.w300,
                  onTapped: () {}
       
        ),
        Icon(
          Icons.autorenew,
          color: primaryGreen,
          size: screenWidth * 0.05,
        ),
      ],
    ),
  ),
)

        ]),
      ),
    );
  }
}

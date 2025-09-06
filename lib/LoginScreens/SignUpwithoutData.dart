import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:golf_game_app/LoginScreens/OTPScreen.dart";
import "package:golf_game_app/LoginScreens/SignUpWithData.dart";

import "../constant/colorCustomize.dart";
import "../ReusableWidgets/GeneralWidgetsReusable.dart";

class SignUpWithoutData extends StatefulWidget {
  const SignUpWithoutData({super.key});

  @override
  State<SignUpWithoutData> createState() => _SignUpWithoutDataState();
}

class _SignUpWithoutDataState extends State<SignUpWithoutData> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
         
          SizedBox(height: screenHeight * 0.09),
          buildText(screenWidth * 0.09,
              normalText: "Sign Up",
              textcolor: appBlack,
              fontweight: FontWeight.bold,
              onTapped: () {}),
          buildText(screenWidth * 0.045,
              normalText: "Please sign up to continue",
              textcolor: grayText,
              fontweight: FontWeight.w300,
              onTapped: () {}),
          SizedBox(height: screenHeight * 0.04),
          buildCustomTextField(
            hintText: 'Email',
            icon: Icons.alternate_email,
            borderRadius: screenWidth * 0.07,
            iconSize: screenWidth * 0.06,
            verticalPadding: screenHeight * 0.02,
            horizontalPadding: screenWidth * 0.03,
            backgroundColor: fieldFill,
          ),
          SizedBox(height: screenHeight * 0.025),
          buildCustomTextField(
            hintText: 'Name',
            icon: Icons.person_outline_sharp,
            borderRadius: screenWidth * 0.07,
            iconSize: screenWidth * 0.06,
            verticalPadding: screenHeight * 0.02,
            horizontalPadding: screenWidth * 0.03,
            backgroundColor: fieldFill,
          ),
          SizedBox(height: screenHeight * 0.025),
          buildCustomTextField(
            hintText: 'Phone Number',
            icon: Icons.phone,
            borderRadius: screenWidth * 0.07,
            iconSize: screenWidth * 0.06,
            verticalPadding: screenHeight * 0.02,
            horizontalPadding: screenWidth * 0.03,
            backgroundColor: fieldFill,
          ),
          SizedBox(height: screenHeight * 0.03),
            buildFooterText(
              onTapFooterLinkTxt1: () {},
              onTapFooterLinkTxt2: () {},
              FooterTxt1: 'By signing up,you\'re agree  to our ',
              FooterLinkTxt1: 'Terms & Conditions',
              FooterTxt2: " and ",
              FooterLinkTxt2: "Privacy Policy",
              fontSize: screenWidth * 0.035,
              linkColor: primaryGreen,
            ),
          SizedBox(height: screenHeight * 0.2),

             buildElevatedButton(
              BtnText: "Sign Up",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignUpWithData(),
                    ));
              },
              height: screenHeight * 0.08,
              fontSize: screenWidth * 0.05,
              borderRadius: screenWidth * 0.03,
              backgroundColor: primaryGreen,
            ),
          SizedBox(height: screenHeight * 0.02),
               Align(
                alignment: Alignment.center,
                 child: buildText(screenWidth * 0.035,
                               normalText: "@ 2023 F2Tech.All rights reserved. ",
                               textcolor: grayText,
                               fontweight: FontWeight.w300,
                               onTapped: () {}),
               ),
        ]),
      ),
    );
  }
}

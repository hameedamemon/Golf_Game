import 'package:flutter/material.dart';
import 'package:golf_game_app/LoginScreens/SetPassword.dart';
import 'package:golf_game_app/LoginScreens/LoginPage.dart';
import 'package:golf_game_app/LoginScreens/OTPScreen.dart';
import 'package:golf_game_app/LoginScreens/SignUpwithoutData.dart';

import '../constant/colorCustomize.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';

class signUpPage extends StatefulWidget {
  const signUpPage({super.key});

  @override
  State<signUpPage> createState() => _signUpPageState();
}

class _signUpPageState extends State<signUpPage> {
  bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            buildLogo('assets/golfImg.png',screenHeight*0.35),
            SizedBox(height: screenHeight * 0.01),
            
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
            buildElevatedButton(
              BtnText: "Sign Up",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignUpWithoutData(),
                    ));
              },
              height: screenHeight * 0.08,
              fontSize: screenWidth * 0.05,
              borderRadius: screenWidth * 0.03,
              backgroundColor: primaryGreen,
            ),
            SizedBox(height: screenHeight * 0.04),
            buildFooterText(
              onTapFooterLinkTxt1: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPage(),
                    ));
              },
              onTapFooterLinkTxt2: () {},
              FooterTxt1: "Joined us before?",
              FooterLinkTxt1: "Login",
              FooterTxt2: "",
              FooterLinkTxt2: "",
              fontSize: screenWidth * 0.035,
              linkColor: primaryGreen,
            ),
          ],
        ),
      ),
    );
  }
}

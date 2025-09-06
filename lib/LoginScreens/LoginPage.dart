import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/DashBoard/Dashboard.dart';
import 'package:golf_game_app/LoginScreens/ChangePassword.dart';
import 'package:golf_game_app/LoginScreens/SetPassword.dart';
import 'package:golf_game_app/LoginScreens/OTPScreen.dart';
import 'package:golf_game_app/LoginScreens/SignUpPage.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/GeneralWidgetsReusable.dart'; // Import reusable widgets

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
            // buildLoginLogo(screenHeight * 0.35),
            buildLogo('assets/golfImg.png', screenHeight*0.35),

            SizedBox(height: screenHeight * 0.01),
            buildText(screenWidth * 0.09,
                normalText: "Login",
                textcolor: appBlack,
                fontweight: FontWeight.bold,
                onTapped: () {}),
            buildText(screenWidth * 0.045,
                normalText: "Please sign in to continue",
                textcolor: grayText,
                fontweight: FontWeight.w300,
                onTapped: () {}),
            SizedBox(height: screenHeight * 0.04),
            buildCustomTextField(
              hintText: 'Name or Phone Number',
              icon: Icons.alternate_email,
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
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
            SizedBox(height: screenHeight * 0.03),
            Align(
              alignment: Alignment.centerRight,
              child: buildText(screenWidth * 0.04,
                  normalText: "Forget Password ?",
                  textcolor: primaryGreen,
                  fontweight: FontWeight.w300, onTapped: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangePassword(),
                    ));
              }),
            ),
            SizedBox(height: screenHeight * 0.03),
            buildElevatedButton(
              BtnText: "Login",
              onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DashBoard(),));
              },
              height: screenHeight * 0.08,
              fontSize: screenWidth * 0.05,
              borderRadius: screenWidth * 0.03,
              backgroundColor: primaryGreen,
            ),
            SizedBox(height: screenHeight * 0.04),
            buildFooterText(
              onTapFooterLinkTxt1: () {},
              onTapFooterLinkTxt2: () {},
              FooterTxt1: '© 2023 F2Tech. All rights reserved ',
              FooterLinkTxt1: 'Terms & Conditions',
              FooterTxt2: " and ",
              FooterLinkTxt2: "Privacy Policy",
              fontSize: screenWidth * 0.035,
              linkColor: primaryGreen,
            ),
          ],
        ),
      ),
    );
  }
}

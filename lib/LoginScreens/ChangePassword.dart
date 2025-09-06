import 'package:flutter/material.dart';

import '../constant/colorCustomize.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';
class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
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
            // buildLogo(screenHeight * 0.35),
            buildLogo('assets/golfImg.png', screenHeight*0.35),

            SizedBox(height: screenHeight * 0.01),
            buildText(screenWidth * 0.09,
                normalText: "Change Password",
                textcolor: appBlack,
                fontweight: FontWeight.bold,
                onTapped: () {}),
            buildText(screenWidth * 0.04,
                normalText: "Please set new password to continue",
                textcolor: grayText,
                fontweight: FontWeight.w300,
                onTapped: () {}),
            SizedBox(height: screenHeight * 0.02),
            buildCustomTextField(
              hintText: 'Current Password',
              icon: Icons.lock_outline_sharp,
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
             SizedBox(height: screenHeight * 0.02),
            buildCustomTextField(
              hintText: 'New Password',
              icon: Icons.lock_reset,
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
             SizedBox(height: screenHeight * 0.02),
            buildCustomTextField(
              hintText: 'Confirm New Password',
              icon: Icons.verified_user_outlined,
              borderRadius: screenWidth * 0.07,
              iconSize: screenWidth * 0.06,
              verticalPadding: screenHeight * 0.02,
              horizontalPadding: screenWidth * 0.03,
              backgroundColor: fieldFill,
            ),
             SizedBox(height: screenHeight * 0.03),
            buildElevatedButton(
              BtnText: "Confirm",
              onTap: () {
              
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
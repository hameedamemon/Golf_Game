import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/DashBoard/SettingPage/EditProfile.dart';
import 'package:golf_game_app/LoginScreens/ChangePassword.dart';
import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
            title: buildText(28,
                normalText: "Setting",
                textcolor: appBlack,
                fontweight: FontWeight.bold,
                onTapped: () {})),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05, vertical: screenHeight * 0.05),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                    color: fieldFill,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildText(20,
                        normalText: "Edit Profile",
                        textcolor: appBlack,
                        fontweight: FontWeight.bold,
                        onTapped: () {}),
                    buildICon(24,
                        selectIcon: Icons.arrow_forward_ios,
                        iconColor: primaryGreen, onTapped: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfile(),
                          ));
                    })
                  ],
                ),
              ),
              SizedBox(
                height: screenHeight * 0.02,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                    color: fieldFill,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildText(20,
                        normalText: "Change Password",
                        textcolor: appBlack,
                        fontweight: FontWeight.bold,
                        onTapped: () {}),
                    buildICon(24,
                        selectIcon: Icons.arrow_forward_ios,
                        iconColor: primaryGreen, onTapped: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChangePassword(),
                          ));
                    })
                  ],
                ),
              ),
              SizedBox(
                height: screenHeight * 0.02,
              ),
              buildFooterText(
                onTapFooterLinkTxt1: () {},
                onTapFooterLinkTxt2: () {},
                FooterTxt1: '© 2023 F2Tech. All rights reserved ',
                FooterLinkTxt1: 'Terms & Conditions',
                FooterTxt2: " and ",
                FooterLinkTxt2: "Privacy Policy",
                fontSize: screenWidth * 0.030,
                linkColor: primaryGreen,
              ),
            ],
          ),
        ));
  }
}

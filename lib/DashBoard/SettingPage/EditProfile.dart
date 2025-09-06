import 'package:flutter/material.dart';

import '../../ReusableWidgets/GeneralWidgetsReusable.dart';
import '../../constant/colorCustomize.dart';
class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {
        final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: Text("Edit Profile"),),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Container(
                      height: screenWidth * 0.2,
                      width: screenWidth * 0.2,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: grey,
                        ),
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        child: Image.asset(
                          "assets/profileImg.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight*0.02,),
              buildText(screenWidth * 0.09,
                  normalText: "Cristiano Jr.",
                  textcolor: appBlack,
                  fontweight: FontWeight.bold,
                  onTapped: () {}),
              buildText(screenWidth * 0.045,
                  normalText: "Edit your information",
                  textcolor: appBlack,
                  fontweight: FontWeight.w300,
                  onTapped: () {}),
              SizedBox(height: screenHeight * 0.04),
         Container(
            
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                    color: fieldFill,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                child: Row(
                 
                  children: [
                        buildICon(24,
                        selectIcon: Icons.face,
                        iconColor: appBlack, onTapped: () {
                     
                    }),
              SizedBox(width: screenWidth * 0.04),

                    buildText(18,
                        normalText: "Alex Simon",
                        textcolor: appBlack,
                        fontweight: FontWeight.bold,
                        onTapped: () {}),
                
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

         Container(
            
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                    color: fieldFill,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                child: Row(
                 
                  children: [
                        buildICon(24,
                        selectIcon: Icons.lock,
                        iconColor: appBlack, onTapped: () {
                     
                    }),
              SizedBox(width: screenWidth * 0.04),

                    buildText(18,
                        normalText: "0321 432434324",
                        textcolor: appBlack,
                        fontweight: FontWeight.bold,
                        onTapped: () {}),
                
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

 Container(
            
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                    color: fieldFill,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                child: Row(
                 
                  children: [
                        buildICon(24,
                        selectIcon: Icons.alternate_email,
                        iconColor: appBlack, onTapped: () {
                     
                    }),
              SizedBox(width: screenWidth * 0.04),

                    buildText(18,
                        normalText: "Alex Simon @ gmail.com",
                        textcolor: appBlack,
                        fontweight: FontWeight.bold,
                        onTapped: () {}),
                
                  ],
                ),
              ),

            Padding(
              padding:  EdgeInsets.only(bottom:screenHeight*0.05),
              child: buildElevatedButton(
                BtnText: "Login",
                onTap: () {
                
                },
                height: screenHeight * 0.08,
                fontSize: screenWidth * 0.05,
                borderRadius: screenWidth * 0.03,
                backgroundColor: primaryGreen,
              ),
            ),
        ],),
      ),
    );
  }
}
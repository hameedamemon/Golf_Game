import 'package:flutter/material.dart';
import 'package:golf_game_app/UserDetail/UserDetailsReusePG.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/GeneralWidgetsReusable.dart';

class UserDetailPlaying extends StatefulWidget {
  const UserDetailPlaying({super.key});

  @override
  State<UserDetailPlaying> createState() => _UserDetailPlayingState();
}

class _UserDetailPlayingState extends State<UserDetailPlaying> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
        body: userDetailReusable(
      context,
      imagePath: "assets/profileImg.png",
      smlcontainerColor: lightblue,
      smlTxt: "playing",
      smlTxtColor: primaryGreen,
      smlIcon: Icons.sports_golf_outlined,
      smlIconColor: primaryGreen,
    
      editBtnText: "Edit",
      trailingWidget: Container(
        decoration: const BoxDecoration(
          color: grey,
          shape: BoxShape.circle,
        ),
        padding: EdgeInsets.all(screenWidth * 0.015),
        child: const Icon(Icons.check, color: Colors.white, size: 20),
        
      ),
childWidget:   ClipRRect(
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        child: Image.asset("assets/profileImg.png", fit: BoxFit.cover),
                      ),
                      EditButtonWidget: 
                        Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: screenHeight * 0.05,
                      width: screenWidth * 0.45,
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        borderRadius: BorderRadius.circular(screenWidth * 0.02),
                      ),
                      child: Row(children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                        ),
                        buildICon(screenWidth * 0.04,
                            selectIcon: Icons.print_outlined, iconColor: appWhite),
                        SizedBox(width: screenWidth * 0.01),
                        buildText(screenWidth * 0.04,
                            normalText: "Print Information", textcolor: appWhite),
                      ]),
                    ),
                    Container(
                      height: screenHeight * 0.05,
                      width: screenWidth * 0.3,
                      decoration: BoxDecoration(
                        color: grey,
                        borderRadius: BorderRadius.circular(screenWidth * 0.02),
                      ),
                      child:  Center(
                        child: Text("Edit",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),

      bottomWidget:  Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                width: screenWidth * 0.4,
                height: screenHeight * 0.08,
                child: ElevatedButton(
                  onPressed:  () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.04),
                    ),
                  ),
                  child: buildText(screenWidth * 0.04,
                      normalText:"Return clubs",
                      textcolor: appWhite),
                ),
              ),
              SizedBox(
                width: screenWidth * 0.4,
                height: screenHeight * 0.08,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.04),
                    ),
                  ),
                  child: buildText(screenWidth * 0.04,
                      normalText: "Take off",
                      textcolor: Colors.red),
                ),
              ),
            ],
          ),
    ));
  }
}

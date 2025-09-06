import 'package:flutter/material.dart';

import '../ReusableWidgets/GeneralWidgetsReusable.dart';
import '../constant/colorCustomize.dart';
import 'UserDetailsReusePG.dart';

class UserCheckIn extends StatefulWidget {
  const UserCheckIn({super.key});

  @override
  State<UserCheckIn> createState() => _UserCheckInState();
}

class _UserCheckInState extends State<UserCheckIn> {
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
      trailingWidget:   Container(
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                            padding: EdgeInsets.all(screenWidth * 0.015),
                            child: const Icon(Icons.add, color: Colors.white, size: 20),
                          ),
childWidget:    Container(
              height: screenWidth * 0.2,
              width: screenWidth * 0.2,
              decoration: BoxDecoration(
                border: Border.all(color:grayText,),
                // color: Colors.grey[200],
                borderRadius: BorderRadius.circular(screenWidth * 0.03),
              ),
              child:  Icon(Icons.camera_alt_outlined, color: Colors.grey),
            ),
                      EditButtonWidget: 
                      Container(
              height: screenHeight * 0.05,
              width: double.infinity,
              decoration: BoxDecoration(
                color:grayText,
                borderRadius: BorderRadius.circular(screenWidth * 0.02),
              ),
              child: const Center(
                child: Text(
                  "Edit",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

      bottomWidget:  Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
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
                      normalText: "Cancel",
                      textcolor: Colors.red),
                ),
              ),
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
                      normalText:"Check_in",
                      textcolor: appWhite),
                ),
              ),
            
            ],
          ),
    ));
  }
}

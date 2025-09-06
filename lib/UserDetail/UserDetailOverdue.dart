import 'package:flutter/material.dart';

import '../ReusableWidgets/GeneralWidgetsReusable.dart';
import '../constant/colorCustomize.dart';
import 'UserDetailsReusePG.dart';

class UserDetailOverdue extends StatefulWidget {
  const UserDetailOverdue({super.key});

  @override
  State<UserDetailOverdue> createState() => _UserDetailOverdueState();
}

class _UserDetailOverdueState extends State<UserDetailOverdue> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
        body: userDetailReusable(
      context,
      imagePath: "assets/profileImg.png",
      smlcontainerColor: lightpink,
      smlTxt: "Overdue",
      smlTxtColor: red,
      smlIcon: Icons.running_with_errors_outlined,
      smlIconColor: red,
    
     
childWidget:   ClipRRect(
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        child: Image.asset("assets/profileImg.png", fit: BoxFit.cover),
                      ),
 editBtnText: "Edit",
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

      trailingWidget:  buildText(screenWidth * 0.05,
                          normalText: "(1)",
                          textcolor: appBlack,
                          fontweight: FontWeight.bold),
      bottomWidget:  Container(
              height: screenHeight * 0.07,
              width: screenWidth*0.8,
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(screenWidth * 0.02),
              ),
              child:  Center(
                child:buildText(screenWidth*0.05, normalText: "Remind", textcolor:appWhite,fontweight: FontWeight.normal)
                
                //  Text(
                //   "Remind",
                //   style: TextStyle(fontWeight: FontWeight.bold),
                // ),
              ),
            ),

    ));
  }
}

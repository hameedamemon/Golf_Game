import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/AddGolf/CustomerInfoCard.dart';
import 'package:golf_game_app/ReusableWidgets/DashBoardReusable.dart';
import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';


Widget userDetailReusable(
  BuildContext context, {
  required String imagePath,
 
 required Color smlcontainerColor,
 required String smlTxt,
 required Color smlTxtColor,
  required IconData smlIcon,
 required Color smlIconColor,

 required String editBtnText,
  Widget? trailingWidget,
   Widget? bottomWidget,
  required Widget childWidget,
  required Widget EditButtonWidget,

 
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return Scaffold(
    appBar: AppBar(
      title: const Text("Details"),
      actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: buildICon(
            screenWidth * 0.08,
            selectIcon: Icons.manage_search_rounded,
            iconColor: primaryGreen,
            onTapped: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => CustomerInfoCard(),));
            },
          ),
        ),
      ],
    ),
    body: Stack(
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Profile + Status
                Row(
                  children: [
                    Container(
                      height: screenWidth * 0.2,
                      width: screenWidth * 0.2,
                      decoration: BoxDecoration(
                        border: Border.all(color: grey),
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                      ),
                      child:
                     childWidget,
                    ),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                      decoration: BoxDecoration(
                        color: smlcontainerColor,
                        borderRadius: BorderRadius.circular(screenWidth * 0.015),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          buildICon(screenWidth * 0.04,
                              selectIcon: smlIcon, iconColor: smlIconColor),
                          SizedBox(width: screenWidth * 0.015),
                          buildText(screenWidth * 0.04,
                              normalText: smlTxt ?? '', textcolor: smlTxtColor ??  Colors.black),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),

                // Name + Contact
                Text(
                  "Mr . Ha Doan",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      CustomTextSpan(context, screenWidth * 0.04,
                          Text: "Sdt: ", TextColor: appBlack),
                      CustomTextSpan(context, screenWidth * 0.04,
                          Text: " 0325691458", TextColor: Colors.grey),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),

                // Buttons: Print + Edit
              EditButtonWidget,
                SizedBox(height: screenHeight * 0.02),

                // Check-in Info
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    detailItem(context, "Check-in date", "22/01/2023",
                        screenWidth * 0.03, screenWidth * 0.04),
                    detailItem(context, "Package", "1 Month",
                        screenWidth * 0.03, screenWidth * 0.04),
                    detailItem(context, "Position",  "R2 - C15",
                        screenWidth * 0.03, screenWidth * 0.04),
                  ],
                ),

                SizedBox(height: screenHeight * 0.02),

                // Clubs Header
                Container(
                  height: screenHeight * 0.05,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(screenWidth * 0.02),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0.015),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          CustomTextSpan(context, screenWidth * 0.042,
                              Text: "Clubs bag ", TextColor: appBlack),
                          CustomTextSpan(context, screenWidth * 0.04,
                              Text: " (14 clubs)", TextColor: grayText),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.01),

                // ListView of Clubs
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 14,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: screenHeight * 0.005),
                      child: Container(
                        padding: EdgeInsets.all(screenWidth * 0.03),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              "assets/detailImg.jpg",
                              height: screenHeight * 0.07,
                            ),
                            SizedBox(width: screenWidth * 0.03),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildText(screenWidth * 0.05,
                                    normalText: "DR",
                                    textcolor: appBlack,
                                    fontweight: FontWeight.bold),
                                buildText(screenWidth * 0.04,
                                    normalText: "Stix", textcolor: grayText),
                              ],
                            ),
                            //  trailingWidget ?? 
                           Spacer(),
if (trailingWidget != null) trailingWidget!,

                          
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

      if (bottomWidget != null)
        Positioned(
          bottom: screenHeight * 0.015,
          left: screenWidth * 0.05,
          right: screenWidth * 0.05,
          child:
           bottomWidget!,
          
        ),
      ],
    ),
  );
}










import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';

import '../constant/colorCustomize.dart';


Widget DashboardContainer(
  context, {
  required Color containerColor,
  required Color iconColor,
  required IconData icons,
  required String title,
  required String value,
  required VoidCallback onTapped,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;

  return GestureDetector(
    onTap:onTapped ,
    child: Container(
     
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(screenWidth * 0.05),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenHeight * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
    
            Container(
              padding: EdgeInsets.all(screenWidth * 0.01),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: Colors.black,
                borderRadius: BorderRadius.circular(screenWidth * 0.017),
              ),
              child: Icon(
                icons,
                size: screenHeight * 0.025,
                color: iconColor,
              ),
            ),
    
            SizedBox(height: screenHeight * 0.022),
    
            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: screenWidth * 0.03,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
    
            // Value
            Text(
              value,
              style: TextStyle(
                fontSize: screenWidth * 0.04,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}


  
  Widget navItem({required IconData icon, required String label,
  required VoidCallback onTapped,
required bool selected,
  }) {
    return Padding(
      
      padding: const EdgeInsets.only(top: 8.0),
      child: GestureDetector(
        onTap: onTapped,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color:selected?primaryGreen:grayText),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color:selected?primaryGreen: Colors.black54),
            )
          ],
        ),
      ),
    );
  }
TextSpan CustomTextSpan(context,double fontSize,

{required String Text,required Color TextColor,}){

  return    TextSpan(
        
        text: Text,
        style: TextStyle(
          color:TextColor,
          fontSize:fontSize ,
          
        ),
      );
}
 Widget detailItem(context, String label, String value,double labelsize,double valuesize) {
    final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;
    return
    //  Padding(
      // padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.04),
      // child:
       Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildText(labelsize, normalText: label, textcolor: grayText),
          // Text(label, style: const TextStyle(color: Colors.grey)),
          //  SizedBox(height:screenHeight*0.02 ),
                   buildText(valuesize, normalText: value, textcolor: appBlack,fontweight:FontWeight.bold,  ),

        ],
      // ),
    );
  }
 Widget buildRow(String title, String value, double screenWidth,
      {Color? color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: screenWidth * 0.04,
              color: Colors.grey[800],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: screenWidth * 0.04,
              fontWeight: FontWeight.w500,
              color: color ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }

import 'package:flutter/material.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashBoardReusable.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';

class CustomerInfoCard extends StatelessWidget {
  const CustomerInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: Text("Changes"),),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth*0.03,),
          child: Column(
            children: [
            
            Row(children: [
              Padding(padding: EdgeInsets.only(left: screenWidth*0.05,top: screenHeight*0.01)),
              buildText(
                screenWidth * 0.04,
                normalText: "Recent",
                textcolor: appBlack,
                fontweight: FontWeight.bold,
              ),
              SizedBox(width: screenWidth * 0.04),
              buildICon(24,
                  selectIcon: Icons.filter_list_outlined,
                  iconColor: appBlack,
                  onTapped: () {}),
            ]),
          
               Container(
                margin: EdgeInsets.all(screenWidth * 0.03),
                padding: EdgeInsets.all(screenWidth * 0.04),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "17 Feb 2023",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: screenHeight * 0.004,
                              horizontal: screenWidth * 0.02),
                          decoration: BoxDecoration(
                            color: grey,
                            borderRadius: BorderRadius.circular(screenWidth * 0.02),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.directions_outlined,
                                  color:grayText, size: screenWidth * 0.04),
                              SizedBox(width: screenWidth * 0.01),
                              Text(
                                "Take off",
                                style: TextStyle(
                                  fontSize: screenWidth * 0.032,
                                  fontWeight: FontWeight.w500,
                                  color:grayText
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
              
                    SizedBox(height: screenHeight * 0.015),
              
                    /// Name and phone
                    Text(
                      "Roman Abramovic",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.045,
                      ),
                    ),
                    Text(
                      "0325691458",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: screenWidth * 0.035,
                      ),
                    ),
              Divider(color: grey,),
                    SizedBox(height: screenHeight * 0.02),
              
                    buildRow("Time", "10:30 AM", screenWidth),
                    buildRow("Last updated position", "Has left", screenWidth),
                    buildRow("Caddie", "Jessica Handsome", screenWidth),
                    buildRow("Note", "The driver received instead", screenWidth,
                        color: appBlack),]),),
             
             
              Container(
                margin: EdgeInsets.all(screenWidth * 0.03),
                padding: EdgeInsets.all(screenWidth * 0.04),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "17 Feb 2023",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: screenHeight * 0.004,
                              horizontal: screenWidth * 0.02),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(screenWidth * 0.02),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.hourglass_bottom,
                                  color: Colors.orange, size: screenWidth * 0.04),
                              SizedBox(width: screenWidth * 0.01),
                              Text(
                                "12 day",
                                style: TextStyle(
                                  fontSize: screenWidth * 0.032,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.orange[800],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
              
                    SizedBox(height: screenHeight * 0.015),
              
                    /// Name and phone
                    Text(
                      "Selena William",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.045,
                      ),
                    ),
                    Text(
                      "0325691458",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: screenWidth * 0.035,
                      ),
                    ),
              Divider(color: grey,),
                    SizedBox(height: screenHeight * 0.02),
              
                    buildRow("Start playing", "10:30 AM", screenWidth),
                    buildRow("End play", "1:30 PM", screenWidth),
                    buildRow("Storage", "1:30 PM", screenWidth),
                    buildRow("Last updated position", "R1 - C18", screenWidth,
                        color: Colors.green),
              
                    SizedBox(height: screenHeight * 0.015),
              
                    Text(
                      "The changes",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.04,
                      ),
                    ),
              
                    SizedBox(height: screenHeight * 0.01),
              
                    buildRow("Add gloves", "x1", screenWidth),
                    buildRow("Add shoes", "x1", screenWidth),
              
                    SizedBox(height: screenHeight * 0.015),
              
                    buildRow("Caddie", "Jessica Handsome", screenWidth),
                    buildRow("Note", "The customer put out 1 clubs", screenWidth),
                  ],
                ),
           
          )])),
      ),
    );
  }

 
}

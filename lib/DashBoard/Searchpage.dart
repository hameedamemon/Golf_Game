import 'package:flutter/material.dart';

import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashBoardReusable.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({
    super.key,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
 
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      
   
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05, vertical: screenHeight * 0.03),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            buildText(
              screenHeight * 0.04,
              normalText: "Search",
              textcolor: appBlack,
              fontweight: FontWeight.bold,
            ),
            SizedBox(
              height: screenHeight * 0.015,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04, vertical: screenHeight * 0.02),
              decoration: BoxDecoration(
                  color: fieldFill,
                  borderRadius: BorderRadius.circular(screenWidth * 0.04)),
              child: Row(
                children: [
                  buildICon(24,
                      selectIcon: Icons.search,
                      iconColor: grayText,
                      onTapped: () {}),
                  SizedBox(width: screenWidth * 0.04),
                  buildText(
                    screenWidth * 0.04,
                    normalText: "Search by name or phone number",
                    textcolor: grayText,
                    fontweight: FontWeight.bold,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: screenHeight * 0.02,
            ),
            Row(children: [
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
            ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.02,
                        vertical: screenHeight * 0.005),
                    child: Container(
                      height: screenHeight * 0.12,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(screenWidth * 0.03),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 2,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ListTile(
                        tileColor: appWhite,
                        leading: Image.asset("assets/profileImg.png"),
                        title: Text("Alex Simon "),
                        subtitle: Text("03321234567"),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text("Jan 10 - Feb 10"),
                            SizedBox(height: screenHeight * 0.005),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth * 0.02),
                              decoration: BoxDecoration(
                                  color: lightblue,
                                  borderRadius:
                                      BorderRadius.circular(screenWidth * 0.015)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.sports_golf_outlined),
                                  SizedBox(width: screenWidth * 0.015),
                                  Text("Playing",
                                      style: TextStyle(
                                          fontSize: screenWidth * 0.03)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                })
          ]),
        ),
      ),
    );
  }
}

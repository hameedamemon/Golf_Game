import 'package:flutter/material.dart';
import 'package:golf_game_app/DashBoard/Searchpage.dart';

import 'package:golf_game_app/constant/colorCustomize.dart';

import '../ReusableWidgets/DashBoardReusable.dart';
import '../ReusableWidgets/GeneralWidgetsReusable.dart';
import 'HomePage.dart';
import 'SettingPage/SettingsPage.dart';

class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

// class _DashBoardState extends State<DashBoard> {
//    PageController mypageController = PageController();
//   int selectedindex = 0;
//     @override
//   void initState() {
//     super.initState();
//     mypageController.addListener(() {
//       setState(() {
//         selectedindex = mypageController.page!.round();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     mypageController.dispose();
//     super.dispose();
//   }
//   void onTapped(int index) {
//     setState(() {
//       selectedindex = index;
//     });
//     mypageController.jumpToPage(selectedindex);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//         // bottomNavigationBar: BottomAppBar(
//         //   child: Container(
//         //     height: screenHeight * 0.09,
//         //     decoration: BoxDecoration(
//         //       color: appWhite,
//         //       borderRadius: BorderRadius.circular(screenWidth * 0.1),
//         //     ),
//         //     padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
//         //     child: Stack(
//         //       alignment: Alignment.center,
//         //       children: [
//         //         Row(
//         //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         //           children: [
//         //             navItem(
//         //               icon: Icons.home_outlined,
//         //               label: "Home",
//         //               onTapped: () => setState(() => selectedIndex = 0),
//         //               selected: selectedIndex == 0,
//         //             ),
//         //             navItem(
//         //               icon: Icons.search,
//         //               label: "Search",
//         //               onTapped: () {
//         //                 setState(() => selectedIndex = 1);
//         //                 Navigator.push(
//         //                   context,
//         //                   MaterialPageRoute(builder: (context) => SearchPage()),
//         //                 );
//         //               },
//         //               selected: selectedIndex == 1,
//         //             ),
//         //           ],
//         //         ),
//         //         Container(
//         //           height: screenHeight * 0.08,
//         //           width: screenHeight * 0.08,
//         //           decoration: BoxDecoration(
//         //               border: Border.all(color: Colors.white70),
//         //               shape: BoxShape.circle,
//         //               color: primaryGreen),
//         //           child: Icon(Icons.qr_code_scanner, color: Colors.white),
//         //         ),
//         //       ],
//         //     ),
//         //   ),
//         // ),
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           leading: Padding(
//             padding: EdgeInsets.only(left: screenWidth * 0.05),
//             child: Container(
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 image: DecorationImage(
//                   image: AssetImage('assets/userImg.png'),
//                 ),
//               ),
//             ),
//           ),
//           title: buildText(14,
//               normalText: "Good Morning Ann!",
//               textcolor: appBlack,
//               fontweight: FontWeight.normal,
//               onTapped: () {}),
//           actions: [
//             IconButton(
//                 icon: Icon(Icons.more_vert, color: Colors.black),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => SettingsPage()),
//                   );
//                 })
//           ],
//         ),
//         body: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
//             child:
//                 Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//               SizedBox(
//                 height: screenHeight * 0.3,
//                 child: Stack(clipBehavior: Clip.none, children: [
//                   ClipRRect(
//                       borderRadius: BorderRadius.circular(screenWidth * 0.05),
//                       child: Image.asset(
//                         "assets/dashboardImg.jpg",
//                         height: screenHeight * 0.25,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       )),
//                   Positioned(
//                       top: screenHeight * 0.01,
//                       left: screenHeight * 0.03,
//                       child: Container(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: screenWidth * 0.04,
//                               vertical: screenHeight * 0.01),
//                           decoration: BoxDecoration(
//                               color: appWhite.withOpacity(0.4),
//                               borderRadius:
//                                   BorderRadius.circular(screenWidth * 0.4)),
//                           child: buildText(14,
//                               normalText: "Select Activity",
//                               textcolor: appBlack,
//                               fontweight: FontWeight.w600,
//                               onTapped: () {}))),
//                   Positioned(
//                     bottom: screenHeight * 0.006,
//                     left: screenWidth * 0.05,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: screenWidth * 0.07,
//                           vertical: screenHeight * 0.02),
//                       decoration: BoxDecoration(
//                           color: appWhite,
//                           border: Border.all(color: grayText.withOpacity(0.8)),
//                           borderRadius:
//                               BorderRadius.circular(screenWidth * 0.03)),
//                       child: Row(children: [
//                         Container(
//                             padding: EdgeInsets.all(screenWidth * 0.02),
//                             decoration: BoxDecoration(
//                                 color: blue, shape: BoxShape.circle),
//                             child: buildICon(18,
//                                 selectIcon:
//                                     Icons.subdirectory_arrow_right_rounded,
//                                 iconColor: appWhite,
//                                 onTapped: () {})),
//                         SizedBox(
//                           width: screenWidth * 0.015,
//                         ),
//                         buildText(14,
//                             normalText: "Check-in",
//                             textcolor: appBlack,
//                             fontweight: FontWeight.bold,
//                             onTapped: () {}),
//                       ]),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: screenHeight * 0.006,
//                     right: screenWidth * 0.05,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: screenWidth * 0.07,
//                           vertical: screenHeight * 0.02),
//                       decoration: BoxDecoration(
//                           color: appWhite,
//                           border: Border.all(color: grayText.withOpacity(0.8)),
//                           borderRadius:
//                               BorderRadius.circular(screenWidth * 0.03)),
//                       child: Row(children: [
//                         Container(
//                             padding: EdgeInsets.all(screenWidth * 0.02),
//                             decoration: BoxDecoration(
//                                 color: primaryGreen, shape: BoxShape.circle),
//                             child: buildICon(18,
//                                 selectIcon: Icons.sports_golf,
//                                 iconColor: appWhite,
//                                 onTapped: () {})),
//                         SizedBox(
//                           width: screenWidth * 0.01,
//                         ),
//                         buildText(14,
//                             normalText: "Take off",
//                             textcolor: appBlack,
//                             fontweight: FontWeight.bold,
//                             onTapped: () {}),
//                       ]),
//                     ),
//                   )
//                 ]),
//               ),
//               SizedBox(
//                 height: screenHeight * 0.02,
//               ),
//               buildText(screenWidth * 0.05,
//                   normalText: "Dashboard",
//                   textcolor: appBlack,
//                   fontweight: FontWeight.bold,
//                   onTapped: () {}),
//               GridView.count(
//                   physics: NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   crossAxisCount: 2,
//                   childAspectRatio: 1.5,
//                   crossAxisSpacing: screenWidth * 0.06,
//                   mainAxisSpacing: screenHeight * 0.03,
//                   children: [
//                     DashboardContainer(context,
//                         containerColor: Pink,
//                         iconColor: Pink,
//                         icons: Icons.warehouse,
//                         title: "STORAGE",
//                         value: "357/400"),
//                     DashboardContainer(context,
//                         containerColor: lightblue,
//                         iconColor: lightblue,
//                         icons: Icons.sports_golf_outlined,
//                         title: "PLAYING",
//                         value: "357/400"),
//                     DashboardContainer(context,
//                         containerColor: lightpink,
//                         iconColor: lightpink,
//                         icons: Icons.running_with_errors_outlined,
//                         title: "OVERDUE",
//                         value: "357/400"),
//                     DashboardContainer(context,
//                         containerColor: grey,
//                         iconColor: grey,
//                         icons: Icons.directions,
//                         title: "TAKEOFF",
//                         value: "357/400"),
//                   ]),
//                


class _DashBoardState extends State<DashBoard> {
  PageController mypageController = PageController();
  int selectedindex = 0;
 List ScreenList= [
    HomePage(),
    SearchPage(),
 
  ];
 

  void onTapped(int index) {
    setState(() {
      selectedindex = index;
    });
   
  }

 

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body:ScreenList[selectedindex],
 bottomNavigationBar: BottomAppBar(
          child: Container(
            height: screenHeight * 0.09,
            decoration: BoxDecoration(
              color: appWhite,
              borderRadius: BorderRadius.circular(screenWidth * 0.1),
            ),
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    navItem(
                      icon: Icons.home_outlined,
                      label: "Home",
                      onTapped: () => setState(() => selectedindex = 0),
                      selected: selectedindex == 0,
                    ),
                    navItem(
                      icon: Icons.search,
                      label: "Search",
                      onTapped: () {
                        setState(() => selectedindex = 1);
                      
                      },
                      selected: selectedindex == 1,
                    ),
                  ],
                ),
                Container(
                  height: screenHeight * 0.08,
                  width: screenHeight * 0.08,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.white70),
                      shape: BoxShape.circle,
                      color: primaryGreen),
                  child: Icon(Icons.qr_code_scanner, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
 ); }}
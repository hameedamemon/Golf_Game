import 'package:flutter/material.dart';
import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';

import '../UserDetail/UserDetailTakeOff.dart';

import '../constant/colorCustomize.dart';

class AddGolf extends StatefulWidget {
  const AddGolf({super.key});

  @override
  State<AddGolf> createState() => _AddGolfState();
}

class _AddGolfState extends State<AddGolf> {
   int selectedPackIndex = 1;
  final List<String> servicePacks = ["1 Month", "3 Month", "6 Month"];

  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
            title: Text("Add golf"),
        ),
        body: Center(child: GestureDetector(
          onTap: () {
              showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  content:  Container(
          
          decoration: BoxDecoration(
            color:appWhite,
            borderRadius: BorderRadius.circular(screenWidth * 0.03),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 2),
              )
            ],
          ),
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                children: [
                  const Icon(Icons.circle, color: Colors.green, size: 12),
                  SizedBox(width: screenWidth * 0.02),
                  Expanded(
                    child: Text(
                      "Information customer",
                      style: TextStyle(
                        fontSize: screenWidth * 0.045,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.close),
                ],
              ),
              SizedBox(height: screenHeight * 0.025),

              /// Form Fields
              buildTextField("Customer’s name*", "Enter customer’s name", screenWidth, screenHeight),
              SizedBox(height: screenHeight * 0.015),

              buildTextField("Phone number*", "Enter customer’s phone number", screenWidth, screenHeight),
              SizedBox(height: screenHeight * 0.015),

              buildTextField("Email", "Enter customer’s email", screenWidth, screenHeight),
              SizedBox(height: screenHeight * 0.03),

              /// Service Pack
              Text(
                "Service pack*",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: screenWidth * 0.04,
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
 Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(servicePacks.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPackIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.015,
                        ),
                        decoration: BoxDecoration(
                          color: selectedPackIndex == index
                              ? Colors.white
                              : Colors.grey[200],
                          border: Border.all(
                            color: selectedPackIndex == index
                                ? Colors.green
                                : Colors.transparent,
                          ),
                          borderRadius: BorderRadius.circular(screenWidth * 0.02),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          servicePacks[index],
                          style: TextStyle(
                            color: selectedPackIndex == index
                                ? Colors.green
                                : Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: List.generate(servicePacks.length, (index) {
              //     return Expanded(
              //       child: GestureDetector(
              //         onTap: () {
              //           setState(() {
              //             selectedPackIndex = index;
              //           });
              //         },
              //         child: Container(
              //           margin: const EdgeInsets.symmetric(horizontal: 4),
              //           padding: EdgeInsets.symmetric(
              //             vertical: screenHeight * 0.015,
              //           ),
              //           decoration: BoxDecoration(
              //             color: selectedPackIndex == index
              //                 ? Colors.white
              //                 : Colors.grey[200],
              //             border: Border.all(
              //               color: selectedPackIndex == index
              //                   ? Colors.green
              //                   : Colors.transparent,
              //             ),
              //             borderRadius: BorderRadius.circular(screenWidth * 0.02),
              //           ),
              //           alignment: Alignment.center,
              //           child: Text(
              //             servicePacks[index],
              //             style: TextStyle(
              //               color: selectedPackIndex == index
              //                   ? Colors.green
              //                   : Colors.black54,
              //               fontWeight: FontWeight.w500,
              //             ),
              //           ),
              //         ),
              //       ),
              //     );
              //   }),
              // ),
              SizedBox(height: screenHeight * 0.03),

              /// Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const UserDetailTakeOff()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: screenHeight * 0.018),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.02),
                    ),
                  ),
                  child: const Text(
                    "Create",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ), // 
                );
              },
            );
          },
          child: Container(
                height: screenHeight * 0.17,
                width: screenHeight * 0.17,
                decoration: BoxDecoration(
                  borderRadius: 
                  BorderRadius.circular(screenWidth*0.05),
                  border: Border.all(color:Colors.white70),
                  shape: BoxShape.rectangle,
                  color:golfcontainerGreen),
              
                child: Column(
                  children: [
                    Padding(padding: EdgeInsets.only(top: screenHeight*0.025)),
                    Icon(Icons.golf_course_outlined, color:primaryGreen,size: screenWidth*0.12,),
                    SizedBox(height: screenHeight*0.01,),
                    Row(children: [
                      Padding(padding: EdgeInsets.only(left: screenWidth*0.06)),
                      buildICon(screenWidth*0.05, selectIcon: Icons.add,iconColor: primaryGreen),
                    buildText(screenWidth*0.035, normalText:" Add", textcolor: primaryGreen, fontweight:FontWeight.normal, onTapped: (){})
          
          
                    ],)
                  ],
                )
              ),
        ), ),
    );
  }
}




  Widget buildTextField(String label, String hint, double screenWidth, double screenHeight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: screenWidth * 0.035,
          ),
        ),
        SizedBox(height: screenHeight * 0.008),
        TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
            hintText: hint,
            hintStyle: TextStyle(fontSize: screenWidth * 0.035),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(screenWidth * 0.02),
            ),
          ),
        ),
      ],
    );
  }


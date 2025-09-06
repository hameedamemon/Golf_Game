import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:golf_game_app/ReusableWidgets/GeneralWidgetsReusable.dart';
import '../constant/colorCustomize.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    String PrivacyPolicy=  '''
[Your Company Name] (\"us\", \"we\", or \"our\") operates the [Your App Name] mobile application (the \"Service\").\n\n"
            "This page informs you of our policies regarding the collection, use, and disclosure of personal data when you use our Service and the choices you have associated with that data.\n\n"
            "We use your data to provide and improve the Service. By using the Service, you agree to the collection and use of information in accordance with this policy.\n\n"
            "### Information Collection and Use\n\n"
            "We collect several different types of information for various purposes to provide and improve our Service to you.\n\n"
            "### Types of Data Collected\n\n"
            "#### Personal Data\n\n"
            "While using our Service, we may ask you to provide us with certain personally identifiable information that can be used to contact or identify you (\"Personal Data\"). Personally identifiable information may include, but is not limited to:\n\n"
            "- Email address\n"
            "- First name and last name\n"
            "- Phone number\n"
            "- Address, State, Province, ZIP/Postal code, City\n"
            "- Cookies and Usage Data\n\n"
            "#### Usage Data\n\n"
            "We may also collect information that your browser sends whenever you visit our Service or when you access the Service by or through a mobile device (\"Usage Data\").\n\n"
            "This Usage Data may''';
    return Scaffold(
      appBar: AppBar(
          backgroundColor: primaryGreen,
          title: Align(
            alignment: Alignment.center,
            child: buildText(30,
                normalText: "Privacy Policy",
                textcolor: appWhite,
                fontweight: FontWeight.bold,
                onTapped: () {}),
          )),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05, vertical: screenHeight * 0.03),
        child: Column(children: [
          Text(
            
            PrivacyPolicy
          ),
        ]),
      ),
    );
  }
}

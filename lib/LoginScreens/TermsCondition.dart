// import 'package:flutter/material.dart';
// import 'package:golf_game_app/LoginScreens/reusableWidgets.dart';
// import 'package:golf_game_app/constant/colorCustomize.dart';

// class TermsCondition extends StatefulWidget {
//   const TermsCondition({super.key});

//   @override
//   State<TermsCondition> createState() => _TermsConditionState();
// }

// class _TermsConditionState extends State<TermsCondition> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
//         child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           buildText(14,
//               normalText: "",
//               textcolor: appBlack,
//               fontweight: FontWeight.w300,
//               onTapped: () {}),
//         ]),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:golf_game_app/constant/colorCustomize.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String termsText = '''
Terms and Conditions

Last updated: July 7, 2025

Please read these Terms and Conditions ("Terms", "Terms and Conditions") carefully before using the [Your App Name] mobile application operated by [Your Company Name] ("us", "we", or "our").

By using this app, you agree to follow these terms. If you do not agree with any part, please do not use the app.

1. Use of App
You must be at least 13 years old to use this app. Do not use the app for any illegal activities.

2. Data and Privacy
We collect some basic data like your name, email, and usage data. This is only used to improve the app and provide better services.

3. Intellectual Property
All images, logos, and content in this app belong to [Your Company Name] and should not be copied or reused without permission.

4. Termination
If you misuse the app or break the rules, we may suspend or stop your access without warning.

5. Changes
We may update these terms at any time. If we do, we will update the "Last updated" date at the top.

For any questions, contact us at support@[yourcompany].com.
''';

    return Scaffold(
      appBar: AppBar(
        title:  Center(child: Text('Terms & Conditions')),
        backgroundColor: primaryGreen,
        foregroundColor:appWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          termsText,
          style: const TextStyle(fontSize: 14, height: 1.5),
        ),
      ),
    );
  }
}

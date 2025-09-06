import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../constant/colorCustomize.dart';

// ✅ Logo Widget
Widget buildLogo(String imagePath, double height) {
  return Center(
    child: Image.asset(
      imagePath,
      height: height,
    ),
  );
}

Widget buildText(
  double ?textSize, {
  required String normalText,
  required Color textcolor,
   FontWeight ?fontweight,
 VoidCallback? onTapped,
}) {
  return GestureDetector(
    onTap: onTapped,
    child: Text(
      normalText,
      style: TextStyle(
        fontSize: textSize,
        color: textcolor,
        fontWeight: fontweight
      ),
    ),
  );
}

Widget buildICon(double iconSize,
    {required IconData selectIcon, Color? iconColor, VoidCallback? onTapped}) {
  return GestureDetector(
      onTap: onTapped,
      child: Icon(
        selectIcon,
        color: iconColor,
        size: iconSize,
      ));
}


// ✅ Text Field
Widget buildCustomTextField({
  required String hintText,
  required IconData icon,
  required double borderRadius,
  required double iconSize,
  required double verticalPadding,
  required double horizontalPadding,
  required Color backgroundColor,
}) {
  return Container(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: Colors.black),
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, size: iconSize),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ),
      ),
    ),
  );
}

// ✅ Password Field
Widget buildPasswordTextField({
  required bool obscureText,
  required VoidCallback onToggle,
  required double borderRadius,
  required double iconSize,
  required double verticalPadding,
  required double horizontalPadding,
  required Color backgroundColor,
}) {
  return Container(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: Colors.black),
    ),
    child: TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: 'Password',
        prefixIcon: Icon(Icons.lock, size: iconSize),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            size: iconSize,
          ),
          onPressed: onToggle,
        ),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ),
      ),
    ),
  );
}

// ✅ Login Button
Widget buildElevatedButton({
  required String BtnText,
  required VoidCallback onTap,
  required double height,
  required double fontSize,
  required double borderRadius,
  required Color backgroundColor,
}) {
  return SizedBox(
    width: double.infinity,
    height: height,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Text(
        BtnText,
        style: TextStyle(
          fontSize: fontSize,
          color: Colors.white,
        ),
      ),
    ),
  );
}

// ✅ Footer
Widget buildFooterText({
  required double fontSize,
  required Color linkColor,
  required String FooterTxt1,
  required String FooterLinkTxt1,
  required String FooterTxt2,
  required String FooterLinkTxt2,
  required VoidCallback? onTapFooterLinkTxt1,
  required VoidCallback? onTapFooterLinkTxt2,
}) {
  return Center(
    child: RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(
          color: Colors.black,
          fontSize: fontSize,
        ),
        children: [
          TextSpan(text: FooterTxt1),
          TextSpan(
            text: FooterLinkTxt1,
            style: TextStyle(color: linkColor),
            recognizer: TapGestureRecognizer()..onTap = onTapFooterLinkTxt1,
          ),
          TextSpan(text: FooterTxt2),
          TextSpan(
            text: FooterLinkTxt2,
            style: TextStyle(color: linkColor),
            recognizer: TapGestureRecognizer()..onTap = onTapFooterLinkTxt2,
          ),
        ],
      ),
    ),
  );
}

Widget OTPCodeBox({
  required int itemCount,
  required double boxHeight,
  required double boxWidth,
  required double borderRadius,
  required Color borderColor,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: List.generate(4, (index) {
      return Container(
          height: boxHeight,
          width: boxWidth,
          decoration: BoxDecoration(
              // color: fieldFill,
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(borderRadius)));
    }),
  );
}

import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future navigateTo({required Widget toPage, bool isRemove = false}) async {
  Navigator.pushAndRemoveUntil(
    navigatorKey.currentContext!,
    MaterialPageRoute(builder: (context) => toPage),
    (route) => !isRemove,
  );
}

void showMsg(String? msg,{bool isError = false}){
  if(msg != null && msg.isNotEmpty){
    ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
      SnackBar(
        backgroundColor: isError ? Colors.red : Colors.green,
          content: Text(msg),
      ),
    );
  }
}

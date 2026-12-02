import 'package:pas_flutter/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "PAS Flutter",
      initialRoute: Routes.loginPage,
      getPages: Routes.myPages,
    );
  }
}

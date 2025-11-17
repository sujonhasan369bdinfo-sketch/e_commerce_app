import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: RouteName.splash_screen,
      getPages: RouteName.routes,

      debugShowCheckedModeBanner: false,
      title: "Flutter_Demo_App",
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xffFEFEFE),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xffFEFEFE),
        ),
          canvasColor: Color(0xffFEFEFE),
      ),
    );
  }
}

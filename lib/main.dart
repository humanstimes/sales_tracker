import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Auth/auth_page.dart';
import 'Pages/homePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SalesTrackerApp());
}

class SalesTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Sales Tracker',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: AuthPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

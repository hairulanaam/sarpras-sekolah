import 'package:flutter/material.dart';
import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';
import 'package:sarprasonlinemobile/features/detail_item/detail.dart';
import 'package:sarprasonlinemobile/features/inventory/inventory.dart';
import 'package:sarprasonlinemobile/features/register/register_page.dart';
import 'package:sarprasonlinemobile/features/welcome/welcome_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      // theme: ThemeData(
      //   primaryColor: primaryColor,
      //   canvasColor: Colors.transparent,
      // ),
      home: DashboardPage(),
    );
  }
}
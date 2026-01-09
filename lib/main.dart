// main.dart
import 'package:flutter/material.dart';
import 'package:uuuu/pages/dasboard.dart';
import 'package:uuuu/widgets/customHeader.dart';
import 'package:uuuu/widgets/drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        endDrawer: RightNavigationDrawer(),
      backgroundColor: Colors.white70,
      appBar: CustomDashboardHeader(),
      body:Dashboard()

    );
  }
}

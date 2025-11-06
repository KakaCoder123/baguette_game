import 'package:flutter/material.dart';
import 'package:preparation/main.dart';
import 'package:preparation/pages/demands_pages.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DemandsPages(),
    );
  }
}

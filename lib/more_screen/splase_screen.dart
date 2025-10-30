import 'dart:async';
import 'package:flutter/material.dart';
import 'add_screen.dart'; // Import your actual home screen here

class SplaseScreen extends StatefulWidget {
  const SplaseScreen({super.key});

  @override
  State<SplaseScreen> createState() => _SplaseScreenState();
}

class _SplaseScreenState extends State<SplaseScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomePage()),
      );
    });  
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
           child:CircleAvatar(backgroundImage:AssetImage("assets/image/img.png"),radius:60,)

        ),
      ),
    );
  }
}

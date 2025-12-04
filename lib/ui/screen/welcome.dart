import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {

  const WelcomeScreen({super.key,required this.click});

  final VoidCallback click;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blue,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome",
              style: TextStyle(
                color: Colors.white,
                fontSize: 38
              ),),
              ElevatedButton(
                onPressed: click, 
                child: Text("Start Quiz")
              )
            ],
          ),
        ),
      ),
    );
  }
}
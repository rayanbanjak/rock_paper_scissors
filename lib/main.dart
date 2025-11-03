import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/GradientContainer.dart';
import 'package:rock_paper_scissors/game.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: Stack(
        children:[
         const GradientContainer(colors: 
        [
          Color.fromARGB(255, 8, 113, 234),
          Color.fromARGB(255, 8, 140, 234),
          Color.fromARGB(255, 8, 19, 234), 
          ],
        ),
        const Game(),
        ],
        ),
       
        ),
    );
  }
}

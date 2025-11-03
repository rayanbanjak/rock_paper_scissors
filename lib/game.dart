//import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'package:flutter/material.dart';
import 'dart:math';

class Game extends StatefulWidget {
  const Game({super.key});
  @override
  State<Game> createState() {
    return _GameState();
  }
}

class _GameState extends State<Game> {
  String playerChoice = "❓";
  String computerchoice = "❓";
  int playerScore = 0;
  int computerScore = 0;
  String resultMessage = " ";

  String getComputerChoice() {
    List<String> choices = ["🖐️", "✊", "✌️"];
    return choices[Random().nextInt(3)];
  }

  String Scores(String player, String computer) {
    if (player == computer) {
      return "IT IS A TIE 😐 ";
      //player choices:
    } else if ((player == "🖐️" && computer == "✊") ||
        (player == "✊" && computer == "✌️") ||
        (player == "✌️" && computer == "🖐️")) {
      playerScore++;
      return "YOU WIN! 🥳";
    } else {
      //computer choice:
      computerScore++;
      return "You LOSE 😪";
    }
  }

  // playing the game :
  void playGame(String Choice) {
    setState(() {
      playerChoice = Choice;
      computerchoice = getComputerChoice();
      resultMessage = Scores(playerChoice, computerchoice);
    });
  }

  void ResetGame() {
    setState(() {
      playerChoice = "❓";
      computerchoice = "❓";
      playerScore = 0;
      computerScore = 0;
      resultMessage = " ";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 120),
        Text(
          "Let's Play Rock-Paper-Scissors ",
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
        //Player Choice:
        SizedBox(height: 80),
        Text(
          "You:$playerChoice",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        //Computer Choice:
        SizedBox(height: 10),
        Text(
          "Computer:$computerchoice",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        //Images:
        //Rock Image: 
        SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 90,
              height: 95,
              child: TextButton(
                onPressed: () {
                  playGame("🖐️");
                },
                style: TextButton.styleFrom(
                  shape: CircleBorder(),
                padding: EdgeInsets.only(top: 10),
                  backgroundColor: Colors.white,
                ),
                child: Image.asset('assets/images/paper.png.jpg',
                height: 60,
                width: 60,
                ),
              ),
            ),
            // Rock Image: 
            SizedBox(width: 10),
            SizedBox(
              width: 90,
              height: 90,
              child: TextButton(
                onPressed: () {
                  playGame("✊");
                },
                style: TextButton.styleFrom(
                  shape: CircleBorder(),
                 padding: EdgeInsets.only(top: 10),
                  backgroundColor: Colors.white,
                ),
                child: Image.asset('assets/images/rock.png.jpg',
                height: 80,
                width: 60,
                ),
              ),
            ),
            //scissors image: 
            SizedBox(width: 10),
    
            SizedBox(
              width: 95,
              height: 95,
              child: TextButton(
                onPressed: () {
                  playGame("✌️");
                },
                style: TextButton.styleFrom(
                  shape: CircleBorder(),
                   padding: EdgeInsets.only(top: 10),
                  backgroundColor: Colors.white,
                ),
                child: Image.asset('assets/images/scissors.png.jpg',
                height: 70,
                width: 60,
                ),
              ),
            ),
          ],
        ),
        //display the result : 
        SizedBox(
          height: 100,
          child: Center(
            child: Text(
              resultMessage,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color:Colors.black,
              ),
            ),
          ),
        ),
        //player score: 
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
            "Your Score:$playerScore",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color:Colors.black,
            ),
            ),
            Text(
              "Computer Score:$computerScore",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        // Reset Icon: 
        SizedBox(height: 20),
        IconButton(
          onPressed: ResetGame,
         icon: Icon(Icons.restart_alt_rounded,color:Colors.redAccent 
         ),
         ),
      ],
        );
  }
}

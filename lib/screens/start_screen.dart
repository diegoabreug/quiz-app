import 'package:flutter/material.dart';
import 'package:quiz_app/constant/constant.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key, required this.stratQuiz});

  final Function() stratQuiz;


  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/image/quiz-logo.png',
              color: Color.fromARGB(150, 255, 255, 255),
              width: 300,),
            SizedBox(height: 80),
            Text('Learn Flutter', style: ktitleStyle,),
            SizedBox(height: 30),
            OutlinedButton.icon(onPressed: stratQuiz,
              label: Text('Start Quiz'),
              icon: Icon(Icons.arrow_right_alt),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
              ),
            )
          ],
        )
    );
  }
}
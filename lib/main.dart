import 'package:flutter/material.dart';
import 'package:quiz_app/quiz.dart';

void main() => runApp(QuizApp());

class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Quiz();
  }
}
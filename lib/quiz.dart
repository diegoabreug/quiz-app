import 'package:flutter/material.dart';
import 'package:quiz_app/screens/question_screen.dart';
import 'package:quiz_app/screens/start_screen.dart';
import 'package:quiz_app/screens/result_screen.dart';
import 'constant/constant.dart';
import 'data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  //Variable que permita controlar en qué pantalla se está
  Widget? activeScreen;

  //Lista para alamecenar las repuestas
  List<String> selectedAnswers = [];

  //funcion para llenar las respuestas en la lista
  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    //validar cuando se llenó la lista
    // y movernos a la pantalla de resumen o ending
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = ResultScreen(
          userAnswers: selectedAnswers,
          startQuiz: switchScreen,
        );
        //Limpiar la lista
        selectedAnswers = [];
      });
    }
  }


  //Función para cambiar de pantalla
  void switchScreen() {
    setState(() {
      activeScreen = QuestionScreen(onSelectedAnswer: chooseAnswer,);
    });
  }


  @override
  void initState() {
    // TODO: implement initState
    activeScreen = StartScreen(stratQuiz: switchScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Quiz App',
        home: Scaffold(
          body: Container(
              decoration: kGeneralStyle,
              child: activeScreen
          ),
        )
    );
  }
}
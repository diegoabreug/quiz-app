import 'package:flutter/material.dart';
import 'package:quiz_app/constant/constant.dart';
import 'package:quiz_app/data/questions.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, required this.onSelectedAnswer});

  final Function(String answer) onSelectedAnswer;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentIndex = 0;

  //funcion a ejecutar cuando se selecciona una respuesta
  void answerQuestion(String selectedAnswer) {
    //anadimos la repuesta sellecionada a la lista
    widget.onSelectedAnswer(selectedAnswer);
    setState(() {
      currentIndex++;
    });
  }


  @override
  Widget build(BuildContext context) {
    final currentItem = questions[currentIndex];

    return Center(
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentItem.question,
              style: kquestionStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ...currentItem.getShuffledList().map((item) {
              return AnswerButton(
                  answerText: item,
                  onTap: (){
                    answerQuestion(item);
                  }
              );
            }),
          ],
        ),
      ),
    );
  }
}

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  final String answerText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          // backgroundColor: const Color.fromARGB(255, 33, 1, 95),
          // foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
        ),
        child: Text(
          answerText,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

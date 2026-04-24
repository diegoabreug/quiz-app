class QuizQuestion {

  QuizQuestion(this.question, this.answers);

  String question;
  List<String> answers;

  List<String> getShuffledList(){
    final shuffledList = List<String>.from(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}
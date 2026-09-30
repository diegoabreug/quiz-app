# Quiz App

A multiple-choice quiz app built with Flutter that shows a results summary with the correct answers at the end.

## Features

- Start screen, question flow and results screen
- Shuffled answer options for each question
- Results summary comparing your answers with the correct ones
- Restart the quiz from the results screen

## Tech stack

- Flutter / Dart

## Getting started

Requires the [Flutter SDK](https://docs.flutter.dev/get-started/install).

```bash
git clone https://github.com/diegoabreug/quiz-app.git
cd quiz-app
flutter pub get
flutter run
```

## Project structure

```
lib/
├── main.dart
├── quiz.dart              # Screen state management
├── data/questions.dart    # Question bank
├── models/quiz_question.dart
└── screens/               # Start, question, result screens
```

## Author

**Diego Abreu** · [GitHub](https://github.com/diegoabreug)

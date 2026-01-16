import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctAnswerIndex;

  Question(this.questionText, this.options, this.correctAnswerIndex);

  bool isCorrect(int answerIndex) {
    return answerIndex == correctAnswerIndex;
  }
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print("🎯 Welcome to the Quiz!\n");

    for (int i = 0; i < questions.length; i++) {
      Question q = questions[i];
      print("Q${i + 1}: ${q.questionText}");

      for (int j = 0; j < q.options.length; j++) {
        print("${j + 1}. ${q.options[j]}");
      }

      stdout.write("Enter your answer (1-${q.options.length}): ");
      String? input = stdin.readLineSync();
      int? answer = int.tryParse(input ?? '');

      if (answer != null && answer >= 1 && answer <= q.options.length) {
        if (q.isCorrect(answer - 1)) {
          print("✅ Correct!\n");
          score++;
        } else {
          print(
            "❌ Wrong! Correct answer: ${q.options[q.correctAnswerIndex]}\n",
          );
        }
      } else {
        print("⚠ Invalid input! Skipping question.\n");
      }
    }

    print("🏁 Quiz finished!");
    print("Your score: $score / ${questions.length}");
  }
}

void main() {
  List<Question> questions = [
    Question("What is the capital of Bangladesh?", [
      "Dhaka",
      "Chittagong",
      "Khulna",
      "Rajshahi",
    ], 0),
    Question("Which language is used for Flutter?", [
      "Python",
      "Dart",
      "C++",
      "Java",
    ], 1),
    Question("Who created Flutter?", [
      "Apple",
      "Google",
      "Microsoft",
      "Facebook",
    ], 1),
  ];

  Quiz quiz = Quiz(questions);
  quiz.start();
}

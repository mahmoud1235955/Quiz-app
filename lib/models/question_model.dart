class QuestionModel {
  final String question;
  final List<Answers> answer;

  QuestionModel({required this.question, required this.answer});
}

class Answers {
  final String answers;
  final bool isCorrect;

  Answers({required this.answers, required this.isCorrect});
}

List<QuestionModel> question = [
  QuestionModel(
    question: "Which of the following is a programming language?",
    answer: [
      Answers(answers: "HTML", isCorrect: false),
      Answers(answers: "CSS", isCorrect: false),
      Answers(answers: "Python", isCorrect: true),
      Answers(answers: "HTTP", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "What is Dart?",
    answer: [
      Answers(answers: " A database language", isCorrect: false),
      Answers(
        answers: "A programming language developed by Google",
        isCorrect: true,
      ),
      Answers(answers: " A markup language", isCorrect: false),
      Answers(answers: "A version of Java", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "What is Flutter mainly used for?",
    answer: [
      Answers(answers: " Game development", isCorrect: false),
      Answers(answers: "Operating system design", isCorrect: false),
      Answers(
        answers: "Cross-platform mobile app development",
        isCorrect: true,
      ),
      Answers(answers: "Server management", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "Which widget is used to create a basic app layout in Flutter?",
    answer: [
      Answers(answers: "AppLayout", isCorrect: false),
      Answers(answers: "Scaffold", isCorrect: true),
      Answers(answers: "MaterialApp", isCorrect: false),
      Answers(answers: "Structure", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "What is the entry point of every Dart application?",
    answer: [
      Answers(answers: "main() function", isCorrect: true),
      Answers(answers: " start() function", isCorrect: false),
      Answers(answers: "init() function", isCorrect: false),
      Answers(answers: " runApp() function", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "Which function is used to run a Flutter app?",
    answer: [
      Answers(answers: " executeApp", isCorrect: false),
      Answers(answers: "startApp", isCorrect: false),
      Answers(answers: "mainApp", isCorrect: false),
      Answers(answers: "runApp", isCorrect: true),
    ],
  ),
  QuestionModel(
    question: "What is a widget in Flutter?",
    answer: [
      Answers(answers: "A function", isCorrect: false),
      Answers(answers: "A variable", isCorrect: false),
      Answers(answers: " A UI component", isCorrect: true),
      Answers(answers: "A package", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "Which of the following is a Stateless widget?",
    answer: [
      Answers(answers: "StatefulBuilder", isCorrect: false),
      Answers(answers: "Text", isCorrect: true),
      Answers(answers: "Checkbox", isCorrect: false),
      Answers(answers: "TextField", isCorrect: false),
    ],
  ),
  QuestionModel(
    question: "What keyword is used to define a constant variable in Dart?",
    answer: [
      Answers(answers: "let", isCorrect: false),
      Answers(answers: "final", isCorrect: false),
      Answers(answers: "const", isCorrect: false),
      Answers(answers: "both B and C", isCorrect: true),
    ],
  ),
  QuestionModel(
    question: "What is the use of the setState() method in Flutter?",
    answer: [
      Answers(answers: " To change the app theme", isCorrect: false),
      Answers(
        answers: "To update the UI when the state changes",
        isCorrect: true,
      ),
      Answers(answers: "To restart the app", isCorrect: false),
      Answers(answers: " To end the app", isCorrect: false),
    ],
  ),
];

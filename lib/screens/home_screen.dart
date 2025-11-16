import 'package:flutter/material.dart';
import 'package:quizapp/models/question_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  bool isSelected = false;
  Answers? selectAnswer;
  bool isLastquestion = false;
  double score = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "Simple Quiz App",
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              "question ${index+1}/10",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
              ),
              Positioned(
                left: -30,
                bottom: 30,
                child: CircleAvatar(radius: 30, backgroundColor: Colors.black),
              ),
              Positioned(
                right: -30,
                bottom: 30,
                child: CircleAvatar(radius: 30, backgroundColor: Colors.black),
              ),
              Positioned(
                top: -20,
                right: 180,
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.check, color: Colors.green, size: 40),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Text(
                  textAlign: TextAlign.center,
                  question[index].question,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          for (int i = 0; i < question[index].answer.length; i++)
            answerButton(answer: question[index].answer[i]),
          nextButton(),
        ],
      ),
    );
  }

  MaterialButton answerButton({required Answers answer}) {
    isSelected = selectAnswer == answer;
    return MaterialButton(
      color: isSelected ? Colors.green : Colors.white,
      minWidth: 220,
      height: 80,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      onPressed: () {
        selectAnswer = answer;
        setState(() {});
      },

      child: Text(
        answer.answers,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontSize: 20,
        ),
      ),
    );
  }

  MaterialButton nextButton() {
    return MaterialButton(
      color: Colors.white,
      minWidth: 350,
      height: 70,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      onPressed: () {
        if (index == question.length - 1) {
          isLastquestion = true;
          if (isLastquestion) {
            showDialog(
              context: context,
              builder: (_) {
                return AlertDialog(
                  title: Text(
                    "${score > question.length / 2 ? "passed" : "faield"}|score is ${score + 1}",
                  ),
                  content: ElevatedButton(
                    onPressed: () {
                      index = 0;
                      score = 0;
                      selectAnswer = null;
                      Navigator.pop(context);
                      setState(() {
                        
                      });
                    },
                    child: Text("Reset"),
                  ),
                );
              },
            );
          }
          setState(() {});
        } else if (selectAnswer!.isCorrect) {
          index++;
          score++;
        } else {
          index++;
        }
        setState(() {});
      },

      child: Text(
        isLastquestion ? "submit" : "next",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontSize: 30,
        ),
      ),
    );
  }
}

//return material app
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/screens/questions_screen.dart';
import 'package:flutter/material.dart';
import 'screens/start_screen.dart';
import 'screens/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  /* Widget? activeScreen; //con il type widget sono meno restrittivo con il tipo

  @override
  void initState() {
    super.initState();
    activeScreen = StartScreen(switchScreen);
  } */

  List<String> selectedAnswers = [];

  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
      /* activeScreen = QuestionsScreen(); */
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  void restartQuiz() {
    selectedAnswers = [];
    setState(() {
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(restartQuiz, chosenAnswers: selectedAnswers);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(31, 208, 133, 216),
                Color.fromARGB(255, 212, 92, 192),
              ],
            ),
          ),
          /* child: activeScreen, */
          child: screenWidget /* activeScreen == 'start-screen'
              ? StartScreen(switchScreen)
              : QuestionsScreen() */,
        ),
      ),
    );
  }
}

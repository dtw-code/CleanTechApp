import 'package:flutter/material.dart';
import 'dart:async'; // For Timer

class QuizScreen extends StatefulWidget {const QuizScreen({super.key});

@override
State<QuizScreen> createState() => _QuizScreenState();
}

class Question {
  final String questionText;
  final List<String> options;
  final int correctAnswerIndex;

  const Question({
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedOptionByUser;

  final List<Question> _questions = [
    Question(
      questionText: "Which of these is NOT a biodegradable waste?",
      options: ["Vegetable Peels", "Plastic Bottle", "Paper", "Leftover Food"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "What does the '3 Rs' principle of waste management stand for?",
      options: [
        "Reduce, Reuse, Recycle",
        "Read, Rewrite, Recite",
        "Red, Round, Robust",
        "Renew, Repair, Reinvest"
      ],
      correctAnswerIndex: 0,
    ),
    Question(
      questionText: "Composting is a process that turns organic waste into:",
      options: ["Toxic Sludge", "Landfill Material", "Nutrient-rich Soil Amendment", "Plastic Pellets"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Which gas is commonly produced in landfills due to anaerobic decomposition?",
      options: ["Oxygen", "Nitrogen", "Methane", "Carbon Dioxide (primarily)"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "What is e-waste?",
      options: [
        "Eco-friendly waste",
        "Edible waste",
        "Electronic waste (discarded electrical or electronic devices)",
        "Emergency waste"
      ],
      correctAnswerIndex: 2,
    ),
  ];

  void _answerQuestion(int selectedIndex) {
    if (_answered) return;

    final bool isCorrect = selectedIndex == _questions[_currentQuestionIndex].correctAnswerIndex;

    setState(() {
      _selectedOptionByUser = selectedIndex;
      _answered = true;
      if (isCorrect) {
        _score++;
      }
    });

    Timer(const Duration(milliseconds: 1500), () {
      setState(() {
        if (_currentQuestionIndex < _questions.length - 1) {
          _currentQuestionIndex++;
          _answered = false;
          _selectedOptionByUser = null;
        } else {
          _showScoreDialog();
        }
      });
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _answered = false;
      _selectedOptionByUser = null;
    });
  }

  void _showScoreDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Quiz Finished!'),
          content: Text('Your Score: $_score / ${_questions.length}'),
          actions: <Widget>[
            TextButton(
              child: const Text('Play Again'),
              onPressed: () {
                Navigator.of(ctx).pop();
                _resetQuiz();
              },
            ),
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop(); // Pop the QuizScreen itself
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Question currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("Quick Quiz", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[700],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              "Question ${_currentQuestionIndex + 1}/${_questions.length}",
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(color: Colors.green[600]),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  currentQuestion.questionText,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(color: Colors.green[800], height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 25.0),
            ...List.generate(currentQuestion.options.length, (index) {
              BorderSide currentBorderSide = BorderSide.none; // Default to no border

              if (_answered) {
                if (index == currentQuestion.correctAnswerIndex) {
                  currentBorderSide = BorderSide(color: Colors.green.shade700, width: 3.0);
                } else if (index == _selectedOptionByUser) {
                  currentBorderSide = BorderSide(color: Colors.red.shade700, width: 3.0);
                }
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 7.0),
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.green[600]), // Keep original button color
                    foregroundColor: MaterialStateProperty.all(Colors.white),
                    padding: MaterialStateProperty.all(const EdgeInsets.symmetric(vertical: 16.0)),
                    textStyle: MaterialStateProperty.all(const TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                    elevation: MaterialStateProperty.all(2.0),
                    shape: MaterialStateProperty.resolveWith<OutlinedBorder>((_) {
                      return RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        side: currentBorderSide, // Apply the determined border here
                      );
                    }),
                    overlayColor: MaterialStateProperty.resolveWith<Color?>(
                          (Set<MaterialState> states) {
                        if (states.contains(MaterialState.hovered)) return Colors.white.withOpacity(0.08);
                        if (states.contains(MaterialState.focused) || states.contains(MaterialState.pressed)) return Colors.white.withOpacity(0.24);
                        return null;
                      },
                    ),
                  ),
                  onPressed: _answered ? null : () => _answerQuestion(index),
                  child: Text(currentQuestion.options[index]),
                ),
              );
            }),
            const Spacer(),
            Text(
              "Score: $_score",
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(color: Colors.green[700], fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

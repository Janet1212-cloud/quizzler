import 'package:flutter/material.dart';
import 'quiz_brain.dart';

void main() {
  runApp(const Quizzler());
}

// Main application
class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const QuizPage(),
    );
  }
}

// Quiz screen
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

// Quiz screen state
class _QuizPageState extends State<QuizPage> {
  final QuizBrain quizBrain = QuizBrain();

  int score = 0;

  List<Icon> scoreKeeper = [];

  // Check the user's answer
  void checkAnswer(bool userAnswer) {
    bool correctAnswer = quizBrain.getCorrectAnswer();
    bool finished = quizBrain.isFinished();

    setState(() {
      if (userAnswer == correctAnswer) {
        score++;

        scoreKeeper.add(
          const Icon(Icons.check, color: Colors.green),
        );
      } else {
        scoreKeeper.add(
          const Icon(Icons.close, color: Colors.red),
        );
      }

      if (!finished) {
        quizBrain.nextQuestion();
      }
    });

    if (finished) {
      showResult();
    }
  }

  // Display quiz results
  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Quiz Completed!'),
          content: Text(
            'Your score is $score out of 10.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  quizBrain.reset();
                  score = 0;
                  scoreKeeper.clear();
                });

                Navigator.pop(context);
              },
              child: const Text('RESTART'),
            ),
          ],
        );
      },
    );
  }

  // Build the quiz screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,

      appBar: AppBar(
        title: const Text('Quizzler'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey.shade800,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Text(
                'Test Your Knowledge!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Expanded(
                child: Center(
                  child: Text(
                    quizBrain.getQuestionText(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),

              // TRUE button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 65),
                ),
                onPressed: () {
                  checkAnswer(true);
                },
                child: const Text(
                  'TRUE',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // FALSE button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 65),
                ),
                onPressed: () {
                  checkAnswer(false);
                },
                child: const Text(
                  'FALSE',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Score and answer indicators
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Score: $score / 10',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                      ),
                    ),
                  ),

                  ...scoreKeeper,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
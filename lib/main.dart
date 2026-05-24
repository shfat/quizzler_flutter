import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'quiz_brain.dart';

// Global instance of QuizBrain to manage quiz logic and state
QuizBrain quizBrain = QuizBrain();

// Entry point of the application
void main() => runApp(Quizzler());

// Main application widget
class Quizzler extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove debug banner
      home: Scaffold(
        backgroundColor: Colors.grey.shade900, // Dark background theme
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

// Stateful widget to manage dynamic quiz UI
class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

// State class containing quiz logic and UI updates
class _QuizPageState extends State<QuizPage> {
  // List to store icons (check/cross) for user answers
  List<Icon> scoreKeeper = [Icon(Icons.quiz, color: Colors.white60)];

  // Flag to prevent further answers after quiz completion
  bool _isQuizFinished = false;

  // Displays the final results alert with user performance statistics
  void _showFinishAlert() {
    // Fetch statistics from QuizBrain
    int totalQuestions = quizBrain.getTotalQuestions();
    int correctAnswers = quizBrain.getCorrectAnswers();
    int wrongAnswers = quizBrain.getWrongAnswers();
    double percentage = quizBrain.getScorePercentage();

    Alert(
      context: context,
      title: "Quiz Finished!",
      desc: '''
          
Your Results:

Total Questions: $totalQuestions
Correct Answers: $correctAnswers
Wrong Answers: $wrongAnswers
Score: ${percentage.toStringAsFixed(1)}%

${percentage >= 70
          ? ' Excellent! Great job!'
          : percentage >= 50
          ? ' Good! Keep practicing!'
          : ' Don\'t give up!'}
      ''',
      // Dynamic alert type based on performance
      type: percentage >= 70
          ? AlertType.success
          : (percentage >= 50 ? AlertType.info : AlertType.warning),

      buttons: [
        DialogButton(
          onPressed: () {
            quizBrain.reset(); // Reset quiz state
            setState(() {
              scoreKeeper = [
                Icon(Icons.quiz, color: Colors.white60),
              ]; // Clear score display
              _isQuizFinished = false; // Allow new game
            });
            Navigator.pop(context); // Close alert dialog
          },
          color: Colors.blue,
          child: Text(
            "RESTART",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ).show();
  }

  // Validates user answer, updates score, and manages quiz flow
  void checkAnswer(bool userPickedAnswer) {
    // Prevent answer registration if quiz is already finished
    if (_isQuizFinished) {
      _showFinishAlert();
      return;
    }

    bool correctAnswer = quizBrain.getQuestionAnswer();
    bool isCorrect = (userPickedAnswer == correctAnswer);

    quizBrain.addScore(isCorrect); // Update score if answer is correct

    setState(() {
      // Add visual feedback icon based on answer correctness
      if (isCorrect) {
        scoreKeeper.add(Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(Icon(Icons.close, color: Colors.red));
      }
    });

    bool isFinished = quizBrain.isFinished();

    if (isFinished) {
      _isQuizFinished = true;
      _showFinishAlert(); // Show results at the end
    } else {
      quizBrain.nextQuestion(); // Move to next question
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Question text area
        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25.0, color: Colors.white),
              ),
            ),
          ),
        ),
        // True button
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                checkAnswer(true);
              },
              child: Text(
                'True',
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
            ),
          ),
        ),
        // False button
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                checkAnswer(false);
              },
              child: Text(
                'False',
                style: TextStyle(fontSize: 20.0, color: Colors.white),
              ),
            ),
          ),
        ),
        // Score keeper row displaying answer history
        Row(children: scoreKeeper),
      ],
    );
  }
}


import 'question.dart';

// Manages quiz logic including questions, answers, and score calculation
class QuizBrain {
  int _questionNumber = 0; // Tracks current question index
  int _score = 0; // Tracks number of correct answers

  // Bank of questions with their respective answers
  List<Question> _questionBank = [
    Question(
      questionText: 'Some cats are actually allergic to humans',
      questionAnswer: true,
    ),
    Question(
      questionText: 'You can lead a cow down stairs but not up stairs.',
      questionAnswer: false,
    ),
    Question(
      questionText: 'Approximately one quarter of human bones are in the feet.',
      questionAnswer: true,
    ),
    Question(questionText: 'A slug\'s blood is green.', questionAnswer: true),
    Question(
      questionText: 'Buzz Aldrin\'s mother\'s maiden name was \"Moon\".',
      questionAnswer: true,
    ),
    Question(
      questionText: 'It is illegal to pee in the Ocean in Portugal.',
      questionAnswer: true,
    ),
    Question(
      questionText:
      'No piece of square dry paper can be folded in half more than 7 times.',
      questionAnswer: false,
    ),
    Question(
      questionText:
      'In London, UK, if you happen to die in the House of Parliament, you are technically entitled to a state funeral, because the building is considered too sacred a place.',
      questionAnswer: true,
    ),
    Question(
      questionText:
      'The loudest sound produced by any animal is 188 decibels. That animal is the African Elephant.',
      questionAnswer: false,
    ),
    Question(
      questionText:
      'The total surface area of two human lungs is approximately 70 square metres.',
      questionAnswer: true,
    ),
    Question(
      questionText: 'Google was originally called \"Backrub\".',
      questionAnswer: true,
    ),
    Question(
      questionText:
      'Chocolate affects a dog\'s heart and nervous system; a few ounces are enough to kill a small dog.',
      questionAnswer: true,
    ),
    Question(
      questionText:
      'In West Virginia, USA, if you accidentally hit an animal with your car, you are free to take it home to eat.',
      questionAnswer: true,
    ),
  ];

  // Advances to the next question if available
  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
    print(_questionNumber);
    print(_questionBank.length);
  }

  // Returns the text of the current question
  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  // Returns the answer of the current question
  bool getQuestionAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  // Checks if the quiz has reached the last question
  bool isFinished() {
    if (_questionNumber >= _questionBank.length - 1) {
      print('finished');
      return true;
    } else {
      print('not finished');
      return false;
    }
  }

  // Resets quiz state for a new game
  void reset() {
    _questionNumber = 0;
    _score = 0;
  }

  // Increments score if the answer is correct
  void addScore(bool isCorrect) {
    if (isCorrect) {
      _score++;
    }
  }

  // Returns total number of questions in the bank
  int getTotalQuestions() {
    return _questionBank.length;
  }

  // Calculates and returns score percentage (0 to 100)
  double getScorePercentage() {
    if (_questionBank.isEmpty) return 0;
    return (_score / _questionBank.length) * 100;
  }

  // Returns the count of correct answers
  int getCorrectAnswers() {
    return _score;
  }

  // Returns the count of wrong answers based on answered questions
  int getWrongAnswers() {
    return (_questionNumber + 1) - _score;
  }
}


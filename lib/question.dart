// Model class representing a single quiz question
class Question {
  String questionText; // The question text to display
  bool questionAnswer; // The correct answer (true/false)

  // Constructor using named parameters for clarity
  Question({required this.questionText, required this.questionAnswer});
}


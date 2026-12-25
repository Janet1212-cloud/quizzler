import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;

  final List<Question> _questionBank = [
    Question('The Earth revolves around the Sun.', true),
    Question('The human body has four lungs.', false),
    Question('Water boils at 100 degrees Celsius at sea level.', true),
    Question('The capital of Nigeria is Lagos.', false),
    Question('Flutter is a framework developed by Google.', true),
    Question('The Pacific Ocean is the largest ocean.', true),
    Question('A square has five sides.', false),
    Question('Plants use sunlight during photosynthesis.', true),
    Question('The Moon produces its own light.', false),
    Question('Dart is the programming language used by Flutter.', true),
  ];

  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  bool isFinished() {
    return _questionNumber >= _questionBank.length - 1;
  }

  void reset() {
    _questionNumber = 0;
  }
}
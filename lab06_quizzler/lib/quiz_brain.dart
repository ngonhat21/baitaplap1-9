import 'question.dart';

class QuizBrain {
  static const _questions = [
    Question('Flutter sử dụng ngôn ngữ Dart.', true),
    Question('Một tuần có tám ngày.', false),
    Question('24 là số chẵn.', true),
    Question('Mặt Trời quay quanh Trái Đất.', false),
    Question('Một hình vuông có bốn cạnh bằng nhau.', true),
  ];

  int _index = 0;
  final List<bool> _results = [];

  int get total => _questions.length;
  int get number => _index + 1;
  int get score => _results.where((result) => result).length;
  bool get finished => _index >= total;
  Question get current => _questions[_index];
  List<bool> get results => List.unmodifiable(_results);

  void answer(bool selected) {
    if (finished) return;
    _results.add(selected == current.answer);
    _index++;
  }

  void restart() {
    _index = 0;
    _results.clear();
  }
}

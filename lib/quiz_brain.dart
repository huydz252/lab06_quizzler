import 'question.dart';

class QuizBrain {
  static const questions = [
    Question('Flutter sử dụng ngôn ngữ Dart.', true),
    Question('Một StatefulWidget không bao giờ thay đổi giao diện.', false),
    Question('Một byte có 8 bit.', true),
    Question('Trái Đất là hành tinh gần Mặt Trời nhất.', false),
    Question('Image.asset dùng để hiển thị hình ảnh trong dự án.', true),
    Question('Một tam giác có bốn cạnh.', false),
    Question(
      'setState thông báo cho Flutter rằng trạng thái đã thay đổi.',
      true,
    ),
    Question('Nước tinh khiết đóng băng ở 0°C tại áp suất tiêu chuẩn.', true),
    Question('Navigator.pop mở một màn hình mới.', false),
    Question('Dart hỗ trợ lập trình hướng đối tượng.', true),
  ];
  int _index = 0;
  final List<bool> _scores = [];
  int get index => _index;
  Question get current => questions[_index];
  List<bool> get scores => List.unmodifiable(_scores);
  int get correct => _scores.where((score) => score).length;
  bool get finished => _scores.length == questions.length;
  void answer(bool value) {
    if (finished) return;
    _scores.add(value == current.answer);
    if (!finished) _index++;
  }

  void reset() {
    _index = 0;
    _scores.clear();
  }
}

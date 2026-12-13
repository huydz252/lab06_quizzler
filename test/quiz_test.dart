import 'package:flutter_test/flutter_test.dart';
import 'package:lab06_quizzler/main.dart';
import 'package:lab06_quizzler/quiz_brain.dart';

void main() {
  test('Scores, termination and reset', () {
    final brain = QuizBrain();
    for (final q in QuizBrain.questions) {
      brain.answer(q.answer);
    }
    expect(brain.finished, true);
    expect(brain.correct, QuizBrain.questions.length);
    brain.answer(false);
    expect(brain.scores.length, QuizBrain.questions.length);
    brain.reset();
    expect(brain.index, 0);
    expect(brain.scores, isEmpty);
    brain.answer(!brain.current.answer);
    expect(brain.correct, 0);
  });
  testWidgets('Final dialog restarts quiz with empty score', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());
    for (final q in QuizBrain.questions) {
      await tester.tap(find.text(q.answer ? 'Đúng' : 'Sai'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Bạn trả lời đúng 10/10 câu.'), findsOneWidget);
    await tester.tap(find.text('Làm lại'));
    await tester.pumpAndSettle();
    expect(find.text('Câu 1/10'), findsOneWidget);
    expect(find.text(QuizBrain.questions.first.text), findsOneWidget);
  });
}

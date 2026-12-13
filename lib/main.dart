import 'package:flutter/material.dart';
import 'quiz_brain.dart';

void main() => runApp(const QuizzlerApp());

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Quizzler',
    theme: ThemeData.dark(),
    home: const QuizPage(),
  );
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final _brain = QuizBrain();
  Future<void> _answer(bool value) async {
    setState(() => _brain.answer(value));
    if (_brain.finished) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Hoàn thành!'),
          content: Text(
            'Bạn trả lời đúng ${_brain.correct}/${QuizBrain.questions.length} câu.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Làm lại'),
            ),
          ],
        ),
      );
      if (mounted) setState(_brain.reset);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Quizzler'), centerTitle: true),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Câu ${_brain.index + 1}/${QuizBrain.questions.length}',
                  textAlign: TextAlign.center,
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Text(
                        _brain.current.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 27),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 58,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _brain.finished ? null : () => _answer(true),
                    child: const Text('Đúng', style: TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 58,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _brain.finished ? null : () => _answer(false),
                    child: const Text('Sai', style: TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 6,
                  children: [
                    for (final score in _brain.scores)
                      Icon(
                        score ? Icons.check : Icons.close,
                        color: score ? Colors.green : Colors.red,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

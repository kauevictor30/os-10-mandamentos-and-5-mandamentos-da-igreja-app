import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import '../models/commandment.dart';
import '../data/commandments_data.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memorização'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<QuizProvider>().resetQuiz();
            },
          ),
        ],
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          if (quizProvider.isCompleted) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.emoji_events,
                    size: 80,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Parabéns!',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Você acertou ${quizProvider.score} de ${quizProvider.totalQuestions}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => quizProvider.resetQuiz(),
                    child: const Text('Tentar Novamente'),
                  ),
                ],
              ),
            );
          }

          final currentQuestion = quizProvider.currentQuestion;

          // Generate options: correct answer + 3 random wrong answers
          final options = _generateOptions(currentQuestion);

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LinearProgressIndicator(
                  value:
                      (quizProvider.currentQuestionIndex + 1) /
                      quizProvider.totalQuestions,
                  backgroundColor: Theme.of(context).dividerColor,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Questão ${quizProvider.currentQuestionIndex + 1}/${quizProvider.totalQuestions}',
                  textAlign: TextAlign.end,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const Spacer(),
                Text(
                  'Qual é o ${currentQuestion.romanNumeral} mandamento?',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                ...options.map(
                  (option) => Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).cardTheme.color,
                        foregroundColor: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color,
                        padding: const EdgeInsets.all(20),
                        alignment: Alignment.centerLeft,
                      ),
                      onPressed: () {
                        final isCorrect = option.id == currentQuestion.id;
                        if (!isCorrect) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Incorreto! Tente memorizar melhor.',
                              ),
                              backgroundColor: Colors.redAccent,
                              duration: Duration(seconds: 1),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Correto!'),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 1),
                            ),
                          );
                        }
                        quizProvider.answerQuestion(isCorrect);
                      },
                      child: Text(
                        option.shortText,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Commandment> _generateOptions(Commandment correct) {
    final all = List<Commandment>.from(commandmentsData);
    all.removeWhere((c) => c.id == correct.id);
    all.shuffle();
    final options = all.take(3).toList();
    options.add(correct);
    options.shuffle();
    return options;
  }
}

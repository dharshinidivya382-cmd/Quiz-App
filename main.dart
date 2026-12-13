import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;

  const Question(this.text, this.options, this.answerIndex);
}

const List<Question> questions = [
  Question('What does AI stand for?', [
    'Artificial Intelligence',
    'Automatic Internet',
    'Advanced Input',
    'Applied Information',
  ], 0),

  Question('Which language is popular in AI?', [
    'HTML',
    'Python',
    'CSS',
    'PHP',
  ], 1),

  Question('What is ML?', [
    'Machine Learning',
    'Manual Logic',
    'Main Language',
    'Memory Link',
  ], 0),

  Question('Which company developed ChatGPT?', [
    'Google',
    'Microsoft',
    'OpenAI',
    'Amazon',
  ], 2),

  Question('Which symbol is used for comments in Python?', [
    '//',
    '#',
    '/*',
    '@',
  ], 1),

  Question('Which data type stores True or False?', [
    'String',
    'Integer',
    'Boolean',
    'Float',
  ], 2),

  Question('Which library is used for data analysis in Python?', [
    'Pandas',
    'Turtle',
    'Random',
    'Time',
  ], 0),

  Question('What does CPU stand for?', [
    'Central Processing Unit',
    'Computer Personal Unit',
    'Central Program Utility',
    'Control Processing User',
  ], 0),

  Question('Which of these is a Python framework?', [
    'Flutter',
    'Django',
    'Photoshop',
    'Excel',
  ], 1),

  Question('What is Deep Learning?', [
    'A type of database',
    'A programming error',
    'A subset of Machine Learning',
    'A web browser',
  ], 2),
];

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Quiz App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int? selected;

  void choose(int i) {
    if (selected != null) return;

    setState(() {
      selected = i;

      if (i == questions[index].answerIndex) {
        score++;
      }
    });
  }

  void next() {
    setState(() {
      index++;
      selected = null;
    });
  }

  void restart() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (index >= questions.length) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.emoji_events,
                  size: 90,
                  color: Colors.deepPurple,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Quiz Completed!',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Text(
                  'Your Score: $score / ${questions.length}',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  score >= 8
                      ? 'Excellent Work!'
                      : score >= 5
                      ? 'Good Job! Keep Learning!'
                      : 'Keep Practising!',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: restart,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = questions[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Quiz App',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            Text(
              'Question ${index + 1} of ${questions.length}',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: (index + 1) / questions.length,
              minHeight: 9,
              backgroundColor: Colors.deepPurple.shade100,
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 35),

            Text(
              q.text,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            for (int i = 0; i < q.options.length; i++)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 14),
                child: ElevatedButton(
                  onPressed: () => choose(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selected == null
                        ? Colors.white
                        : i == q.answerIndex
                        ? Colors.green.shade100
                        : i == selected
                        ? Colors.red.shade100
                        : Colors.white,
                    foregroundColor: Colors.black87,
                    elevation: 1,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: selected == null
                            ? Colors.deepPurple.shade100
                            : i == q.answerIndex
                            ? Colors.green
                            : i == selected
                            ? Colors.red
                            : Colors.deepPurple.shade100,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          q.options[i],
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      if (selected != null && i == q.answerIndex)
                        const Icon(Icons.check_circle, color: Colors.green),
                      if (selected == i && i != q.answerIndex)
                        const Icon(Icons.cancel, color: Colors.red),
                    ],
                  ),
                ),
              ),

            if (selected != null) ...[
              const SizedBox(height: 10),
              Text(
                selected == q.answerIndex
                    ? 'Correct Answer! Great job!'
                    : 'Wrong Answer! Check the green option.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: selected == q.answerIndex ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: Text(
                    index == questions.length - 1
                        ? 'View Results'
                        : 'Next Question',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

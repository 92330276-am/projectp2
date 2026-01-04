import 'package:flutter/material.dart';
import 'Question.dart';
import 'question_api.dart';
import 'ScoreboardScreen.dart';

class QuizScreen extends StatefulWidget {
  final String username;
  final int userId;

  const QuizScreen({
    Key? key,
    required this.username,
    required this.userId,
  }) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> quizQuestions = [];
  int currentQuestion = 0;
  int score = 0;
  int? selectedOption;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  void fetchQuestions() async {
    try {
      final questions = await QuestionService.fetchRandomQuestions();
      setState(() {
        quizQuestions = questions;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching questions: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void checkAnswer() {
    if (selectedOption == quizQuestions[currentQuestion].correctIndex) {
      score++;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Correct"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Wrong"),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() {
      currentQuestion++;
      selectedOption = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Colors.red[50],
        body: Center(
          child: CircularProgressIndicator(color: Colors.redAccent),
        ),
      );
    }

    if (quizQuestions.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.red[50],
        body: Center(
          child: Text(
            "No questions available. Please try again later.",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    if (currentQuestion >= quizQuestions.length) {
      return Scaffold(
        backgroundColor: Colors.red[50],
        appBar: AppBar(
          backgroundColor: Colors.redAccent,
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.local_hospital, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'FirstAidApp',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events, size: 80, color: Colors.redAccent),
              SizedBox(height: 20),
              Text(
                "Quiz Finished !",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Your score: $score / ${quizQuestions.length}",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () async {
                  // حفظ النتيجة
                  await QuestionService.saveScore(widget.userId, score);

                  // الانتقال للـ Scoreboard
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ScoreboardScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.emoji_events),
                label: Text("View Scoreboard"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 15),
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.home),
                label: Text("Back to Home"),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final q = quizQuestions[currentQuestion];

    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_hospital, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'FirstAidApp',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Q${currentQuestion + 1}: ${q.text}",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          SizedBox(height: 20),
          ...List.generate(q.options.length, (index) {
            return RadioListTile<int>(
              value: index,
              groupValue: selectedOption,
              title: Text(
                q.options[index],
                style: TextStyle(color: Colors.black),
                textAlign: TextAlign.center,
              ),
              activeColor: Colors.redAccent,
              onChanged: (value) {
                setState(() {
                  selectedOption = value;
                });
              },
            );
          }),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: selectedOption == null ? null : checkAnswer,
            child: Text("Submit"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
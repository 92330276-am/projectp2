import 'package:flutter/material.dart';
import 'question_api.dart';

class ScoreboardScreen extends StatefulWidget {
  const ScoreboardScreen({Key? key}) : super(key: key);

  @override
  State<ScoreboardScreen> createState() => _ScoreboardScreenState();
}

class _ScoreboardScreenState extends State<ScoreboardScreen> {
  List<Map<String, dynamic>> topScores = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTopScores();
  }

  void fetchTopScores() async {
    try {
      final scores = await QuestionService.getTopScores();
      setState(() {
        topScores = scores;
        isLoading = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.emoji_events, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "Top Scores",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: isLoading
          ? Center(
        child: CircularProgressIndicator(color: Colors.redAccent),
      )
          : topScores.isEmpty
          ? Center(
        child: Text(
          "No scores yet!",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: topScores.length,
        itemBuilder: (context, index) {
          final s = topScores[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: index == 0
                    ? Colors.amber
                    : index == 1
                    ? Colors.grey[400]
                    : index == 2
                    ? Colors.brown[300]
                    : Colors.redAccent,
                child: Text(
                  "#${index + 1}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              title: Text(
                s['username'],
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,

                ),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "${s['score']} pts",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
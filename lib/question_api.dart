import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Question.dart';

class QuestionService {
  static const String baseUrl = "http://amanimahamid.atwebpages.com";

  static Future<List<Question>> fetchRandomQuestions() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/get_questions.php"),
      );

      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((q) => Question(
          id: int.parse(q['id'].toString()),
          text: q['text'],
          options: List<String>.from(q['options']),
          correctIndex: q['correctIndex'],
        )).toList();
      } else {
        throw Exception('Failed to load questions');
      }
    } catch (e) {
      print("Error in QuestionService: $e");
      throw Exception('Failed to load questions');
    }
  }

  static Future<bool> saveScore(int userId, int score) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/save_score.php"),
        body: {
          "user_id": userId.toString(),
          "score": score.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["success"] ?? false;
      }
      return false;
    } catch (e) {
      print("Error saving score: $e");
      return false;
    }
  }

  static Future<List<Map<String, dynamic>>> getTopScores() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/get_top_scores.php"),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return List<Map<String, dynamic>>.from(data);
      } else {
        throw Exception("Failed to load top scores");
      }
    } catch (e) {
      print("Error getting top scores: $e");
      throw Exception("Failed to load top scores");
    }
  }
}
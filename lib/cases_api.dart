import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Case.dart';

Future<List<Case>> fetchCases() async {
  try {
    final url = Uri.parse("http://amanimahamid.atwebpages.com/get_cases.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body) as List;

      List<Case> loadedCases = jsonData.map((row) {
        return Case.fromJson(row);
      }).toList();

      return loadedCases;
    } else {
      return [];
    }
  } catch (e) {
    print("Error fetching cases: $e");
    return [];
  }
}


import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> fetchCaseDetails(int caseId) async {
  try {
    final url = Uri.parse("http://amanimahamid.atwebpages.com/get_case_details.php");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({'case_id': caseId}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data;
    } else {
      return {};
    }
  } catch (e) {
    print("Error fetching case details: $e");
    return {};
  }
}
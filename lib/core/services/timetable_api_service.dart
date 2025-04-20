import 'dart:convert';
import 'package:http/http.dart' as http;

class TimetableApiService {
  static const String baseUrl = "http://127.0.0.1:5000";

  static Future<Map<String, dynamic>> generateTimetable({
    required List<String> sections,
    required int numOfRooms,
    required Map<String, int> courseSessions,
    required Map<String, Map<String, String?>> sectionCourseTeacher,
  }) async {
    final url = Uri.parse("$baseUrl/generate-timetable");

    final body = jsonEncode({
      "sections": sections,
      "num_of_rooms": numOfRooms,
      "course_sessions_per_week": courseSessions,
      "section_course_teacher": sectionCourseTeacher,
    });

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    // print('📥 Response status: ${response.statusCode}');
    // print('📥 Raw response body: ${response.body}');

    if (response.statusCode == 200) {
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        } else {
          throw Exception("Response is not a valid JSON object.");
        }
      } catch (e) {
        throw Exception("Failed to parse response: $e");
      }
    } else {
      throw Exception(
          "Failed to generate timetable. Status code: ${response.statusCode}");
    }
  }
}

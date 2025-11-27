import 'dart:convert';
import 'package:enrollment_app/core/api/api_connection.dart';
import 'package:http/http.dart' as http;

class StudentRepository {
 
  static Future<Map<String, dynamic>> registerStudent({
    required Map<String, dynamic> studentData,
    required String psaBase64,
    required String reportCardBase64,
    required String idPictureBase64,
  }) async {
    try {
      print('Sending request to: ${API.register}');
      
      final response = await http.post(
        Uri.parse('${API.register}'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          ...studentData,
          'psa': psaBase64,
          'reportCard': reportCardBase64,
          'idPicture': idPictureBase64,
        }),
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server error: ${response.body}');
      }
    } catch (e) {
      print('Error in registerStudent: $e');
      throw Exception('Connection error: $e');
    }
  }

  static Future<bool>checkLrn(String lrn)async{
    final url = Uri.parse("${API.checkLrn}/$lrn");

      try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['exists'] == true;
      } else {
        throw Exception('Error checking LRN');
      }
    } catch (e) {
      throw Exception('Connection error: $e');
    }
  }
}
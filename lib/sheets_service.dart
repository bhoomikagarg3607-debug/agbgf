import 'dart:convert';
import 'package:http/http.dart' as http;

class SheetsService {
  static const String sheetUrl =
      "https://script.google.com/macros/s/AKfycbzlqu4NmjrJr0md8bdx8iGxnLH-anl_C9_2s-dl2anzvlxmHAVN0_pK7ZdHrSyuwQh1/exec";

  static Future<void> registerStudent({
    required String name,
    required String email,
    required String enrollment,
    required String hostel,
    required String mess,
  }) async {
    await http.post(
      Uri.parse(sheetUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "type": "register",
        "name": name,
        "email": email,
        "enrollment": enrollment,
        "hostel": hostel,
        "mess": mess,
      }),
    );
  }


  static Future<void> submitReview({
    required String name,
    required String email,
    required String meal,
    required int rating,
    required String review,
  }) async {
    await http.post(
      Uri.parse(sheetUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "type": "review",
        "name": name,
        "email": email,
        "date": DateTime.now().toString().split(" ")[0],
        "meal": meal,
        "rating": rating,
        "review": review,
      }),
    );
  }
}
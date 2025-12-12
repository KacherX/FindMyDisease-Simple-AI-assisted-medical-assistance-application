import 'dart:convert';
import 'package:http/http.dart' as http;

class ConnectOpenAI {
  Future<String> findDisease({required String age, required String gender, required String symptoms}) async {
    final url = Uri.parse('http://192.168.0.18:5000/analyze');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "age": age,
        "gender": gender,
        "symptoms": symptoms,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      String diagnosis = data['response'];
      return diagnosis;
    } else {
      print("Hata: ${response.statusCode}");
    }

    return "Kriterlerinize uyusan hastalik bulunamadi.";
  }
}

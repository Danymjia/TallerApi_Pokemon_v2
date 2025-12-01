import 'dart:convert';
import 'package:http/http.dart' as http;

class DogService {
  final String baseUrl = 'https://dog.ceo/api';

  Future<String> getRandomDogImage() async {
    final response = await http.get(Uri.parse('$baseUrl/breeds/image/random'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['message'];
    } else {
      throw Exception('Failed to load dog image');
    }
  }
}

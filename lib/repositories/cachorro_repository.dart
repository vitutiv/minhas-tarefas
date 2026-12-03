import 'dart:convert';

import 'package:http/http.dart' as http;

class CachorroRepository {
  Future<String> buscarImagem() async {
    try {
      final response = await http.get(
        Uri.parse('https://random.dog/woof.json'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['url'];
      } else {
        throw Exception('Erro ao buscar imagem: ${response.statusCode}.');
      }
    } catch (ex) {
      throw Exception(ex.toString());
    }
  }
}

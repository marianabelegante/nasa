import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/nasa_model.dart';

// Classe controladora responsável pela comunicação com a API da NASA.
class NasaController {
  // Endpoint da API APOD (Astronomy Picture of the Day).
  static const String _baseUrl = 'https://api.nasa.gov/planetary/apod?api_key=ff4oC1f3scMmvzxK6trvpQxbhxqg7IiJPFdSaXbk';

  // Método estático para buscar a imagem astronômica do dia.
  // Retorna um Future que resolverá para um objeto NasaModel.
  static Future<NasaModel> buscarImagemDoDia() async {
    try {
      // Constrói a URL final.
      final Uri url = Uri.parse(_baseUrl);

      // Realiza a requisição GET para a API.
      final response = await http.get(url);

      // Verifica se a requisição foi bem-sucedida (status code 200).
      if (response.statusCode == 200) {
        // Decodifica o corpo da resposta JSON e cria um objeto NasaModel.
        return NasaModel.fromJson(json.decode(response.body));
      } else {
        // Se o servidor não retornar 200, lança uma exceção com uma mensagem de erro.
        throw Exception('Falha ao carregar dados da NASA. Status: ${response.statusCode}');
      }
    } catch (e) {
      // Captura qualquer erro que ocorra durante a requisição e lança uma exceção.
      print('Erro na chamada da API: $e');
      throw Exception('Erro ao conectar-se à API da NASA: $e');
    }
  }
}
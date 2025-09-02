// Classe que representa o modelo de dados da imagem do dia da NASA (APOD).
class NasaModel {
  final String titulo;
  final String url;
  final String explicacao;
  final String data;

  // Construtor da classe.
  NasaModel({
    required this.titulo,
    required this.url,
    required this.explicacao,
    required this.data,
  });

  // Factory constructor para criar uma instância de NasaModel a partir de um mapa JSON.
  // Isso é útil para decodificar a resposta da API.
  factory NasaModel.fromJson(Map<String, dynamic> json) {
    return NasaModel(
      titulo: json['title'] ?? 'Sem Título',
      url: json['url'] ?? '',
      explicacao: json['explanation'] ?? 'Sem Explicação',
      data: json['date'] ?? '',
    );
  }

  // Método para converter uma instância de NasaModel em um mapa.
  // Isso é útil para salvar os dados no Firestore.
  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'url': url,
      'explicacao': explicacao,
      'data': data,
    };
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/nasa_model.dart';

// Classe controladora responsável pela interação com o Firebase Firestore.
class FirebaseController {
  // Instância do Firestore para acessar o banco de dados.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Referência para a coleção 'historico' no Firestore.
  // Se a coleção não existir, ela será criada automaticamente.
  late final CollectionReference<NasaModel> _historicoRef;

  FirebaseController() {
    _historicoRef = _firestore.collection('historico').withConverter<NasaModel>(
          // Converte um DocumentSnapshot do Firestore para um objeto NasaModel.
          fromFirestore: (snapshots, _) => NasaModel.fromJson(snapshots.data()!),
          // Converte um objeto NasaModel para um mapa que pode ser salvo no Firestore.
          toFirestore: (nasaModel, _) => nasaModel.toJson(),
        );
  }

  // Método para salvar os dados de uma consulta no Firestore.
  // O ID do documento será a data, para evitar duplicatas para o mesmo dia.
  Future<void> salvarConsulta(NasaModel dados) async {
    try {
      // Usa o método 'set' com o ID do documento sendo a data para criar ou sobrescrever.
      await _historicoRef.doc(dados.data).set(dados);
      print('Dados salvos no Firestore para a data: ${dados.data}');
    } catch (e) {
      // Em caso de erro, imprime a falha no console.
      print('Erro ao salvar no Firestore: $e');
    }
  }

  // Método para buscar o histórico de consultas do Firestore.
  // Retorna um Stream que emite uma lista de NasaModel sempre que os dados mudam.
  Stream<List<NasaModel>> buscarHistorico() {
    // Retorna um stream da coleção, ordenado pela data em ordem decrescente.
    // O 'snapshots()' escuta mudanças em tempo real na coleção.
    return _historicoRef
        .orderBy('data', descending: true)
        .snapshots()
        .map((querySnapshot) {
      // Mapeia os documentos do snapshot para uma lista de objetos NasaModel.
      return querySnapshot.docs.map((doc) => doc.data()).toList();
    });
  }
}

import 'package:flutter/material.dart';
import '../controller/firebase_controller.dart';
import '../model/nasa_model.dart';
import 'package:intl/intl.dart';

// Tela que exibe o histórico de imagens consultadas, buscando dados do Firestore.
class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  // Instância do controller do Firebase.
  final FirebaseController _firebaseController = FirebaseController();
  // Stream que conterá a lista de dados do histórico.
  late Stream<List<NasaModel>> _historicoStream;

  @override
  void initState() {
    super.initState();
    // Inicia a escuta do stream de histórico do Firebase.
    _historicoStream = _firebaseController.buscarHistorico();
  }

  // Formata a data do formato 'YYYY-MM-DD' para 'dd/MM/yyyy'.
  String _formatarData(String data) {
    try {
      final DateTime parsedDate = DateTime.parse(data);
      return DateFormat('dd/MM/yyyy').format(parsedDate);
    } catch (e) {
      return data; // Retorna a data original se houver erro de parsing.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Histórico'),
        backgroundColor: Colors.transparent,
      ),
      // Container com o fundo gradiente.
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020412), Color(0xFF192A56)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        // Utiliza um StreamBuilder para construir a UI com base nos dados do Firebase.
        child: StreamBuilder<List<NasaModel>>(
          stream: _historicoStream,
          builder: (context, snapshot) {
            // Estado de carregamento.
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            // Estado de erro.
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Erro ao carregar histórico: ${snapshot.error}',
                  style: TextStyle(color: Colors.redAccent),
                ),
              );
            }
            // Estado sem dados.
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Nenhum item no histórico.'));
            }

            // Estado com dados.
            final historico = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 100,
                left: 12,
                right: 12,
                bottom: 20,
              ),
              itemCount: historico.length,
              itemBuilder: (context, index) {
                final item = historico[index];
                return Card(
                  color: const Color(0xFF1A2A4A).withOpacity(0.8),
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip
                      .antiAlias, // Garante que o conteúdo do Card respeite as bordas arredondadas
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        // Miniatura da imagem.
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            item.url,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 80,
                                height: 80,
                                color: Colors.black26,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: Colors.white54,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Coluna com Título e Data.
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item.titulo,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _formatarData(item.data),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

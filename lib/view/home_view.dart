import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controller/nasa_controller.dart';
import '../controller/firebase_controller.dart';
import '../model/nasa_model.dart';
import '../routes/app_routes.dart';

// A tela principal da aplicação, que exibe a imagem do dia da NASA.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // Futuro que conterá os dados da imagem do dia.
  late Future<NasaModel> _nasaModelFuture;
  // Instância do controller do Firebase.
  final FirebaseController _firebaseController = FirebaseController();

  @override
  void initState() {
    super.initState();
    // Inicia a busca pelos dados assim que a tela é carregada.
    _carregarDados();
  }

  // Método para buscar os dados da API da NASA.
  void _carregarDados() {
    // Atribui o resultado da chamada da API ao futuro.
    _nasaModelFuture = NasaController.buscarImagemDoDia();
    // Salva o resultado no Firebase quando o futuro for resolvido.
    _nasaModelFuture.then((dados) {
      // Verifica se o tipo de mídia é uma imagem antes de salvar.
      // A API pode retornar vídeos, que não seriam exibidos por Image.network.
      if (dados.url.toLowerCase().endsWith('.jpg') || dados.url.toLowerCase().endsWith('.jpeg') || dados.url.toLowerCase().endsWith('.png')) {
        _firebaseController.salvarConsulta(dados);
      }
    }).catchError((error) {
       // Tratamento de erro, se necessário.
       print("Erro ao carregar ou salvar dados: $error");
    });
  }

  // Formata a data do formato 'YYYY-MM-DD' para 'dd/MM/yyyy'.
  String _formatarData(String data) {
    try {
      final DateTime parsedDate = DateTime.parse(data);
      return DateFormat('dd/MM/yyyy').format(parsedDate);
    } catch (e) {
      return data; // Retorna a data original em caso de erro.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Container para o fundo com gradiente.
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020412), Color(0xFF192A56)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // AppBar customizada que flutua.
              SliverAppBar(
                floating: true,
                pinned: false,
                snap: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: const Text('NASA Explorer'),
                actions: [
                  // Botão para navegar para a tela de histórico.
                  IconButton(
                    icon: const Icon(Icons.history, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.HISTORICO);
                    },
                  ),
                ],
              ),
              // Conteúdo principal da tela.
              SliverToBoxAdapter(
                child: FutureBuilder<NasaModel>(
                  future: _nasaModelFuture,
                  builder: (context, snapshot) {
                    // Estado de carregamento.
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        heightFactor: 10,
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    // Estado de erro.
                    if (snapshot.hasError) {
                      return Center(
                        heightFactor: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            'Erro ao carregar a imagem: ${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      );
                    }
                    // Estado com dados.
                    if (snapshot.hasData) {
                      final dados = snapshot.data!;
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Imagem do dia com bordas arredondadas e sombra.
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16.0),
                              child: Image.network(
                                dados.url,
                                fit: BoxFit.cover,
                                // Placeholder enquanto a imagem carrega.
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                            : null,
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                },
                                // Widget de erro caso a imagem não carregue.
                                errorBuilder: (context, error, stackTrace) {
                                  return const AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: Icon(Icons.broken_image, size: 50, color: Colors.white54),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Título da imagem.
                            Text(
                              dados.titulo,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            // Data da imagem.
                            Text(
                              _formatarData(dados.data),
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70),
                            ),
                            const SizedBox(height: 16),
                            // Explicação da imagem.
                            Text(
                              dados.explicacao,
                              style: Theme.of(context).textTheme.bodyMedium,
                              textAlign: TextAlign.justify,
                            ),
                          ],
                        ),
                      );
                    }
                    // Estado padrão (não deve ser alcançado).
                    return const Center(
                      child: Text('Nenhum dado disponível.'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

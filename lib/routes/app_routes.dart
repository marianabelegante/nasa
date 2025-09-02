import 'package:flutter/material.dart';
import '../view/home_view.dart';
import '../view/history_view.dart';

// Classe responsável por centralizar e gerenciar as rotas da aplicação.
class AppRoutes {
  // Nomes das rotas definidos como constantes estáticas para evitar erros de digitação.
  static const HOME = '/';
  static const HISTORICO = '/historico';

  // Método estático que gera as rotas com base no nome da rota solicitada.
  static Route<dynamic> gerarRotas(RouteSettings settings) {
    switch (settings.name) {
      case HOME:
        // Retorna a rota para a tela inicial (HomeView).
        return MaterialPageRoute(builder: (_) => const HomeView());
      case HISTORICO:
        // Retorna a rota para a tela de histórico (HistoryView).
        return MaterialPageRoute(builder: (_) => const HistoryView());
      default:
        // Rota padrão caso nenhuma rota corresponda. Exibe uma tela de erro.
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Erro')),
            body: const Center(
              child: Text('Página não encontrada!'),
            ),
          ),
        );
    }
  }
}
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'routes/app_routes.dart';
import 'firebase_options.dart';

// Ponto de entrada da aplicação.
void main() async {
  // Garante que os bindings do Flutter foram inicializados.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Firebase antes de rodar a aplicação.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Inicia a aplicação.
  runApp(const NasaExplorerApp());
}

// Widget raiz da aplicação.
class NasaExplorerApp extends StatelessWidget {
  const NasaExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título da aplicação.
      title: 'NASA Explorer',

      // Remove o banner de "Debug".
      debugShowCheckedModeBanner: false,

      // Define o tema global da aplicação.
      theme: ThemeData(
        // Ativa o Material 3.
        useMaterial3: true,
        // Define o modo escuro (dark mode).
        brightness: Brightness.dark,
        // Define a cor de fundo padrão para o Scaffold.
        scaffoldBackgroundColor: const Color(0xFF0D1B2A),
        // Define a fonte principal.
        fontFamily: 'Roboto',
        // Define o tema da AppBar.
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFFE0E1DD),
          ),
        ),
        // Define o tema dos textos.
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            color: Color(0xFFE0E1DD),
            fontSize: 16,
            height: 1.5,
          ),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
          titleMedium: TextStyle(color: Color(0xFFE0E1DD), fontSize: 18),
        ),
      ),

      // Rota inicial da aplicação.
      initialRoute: AppRoutes.HOME,

      // Gera as rotas com base na configuração centralizada.
      onGenerateRoute: AppRoutes.gerarRotas,
    );
  }
}

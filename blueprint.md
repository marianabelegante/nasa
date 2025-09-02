# Visão Geral do Projeto

Este é um aplicativo Flutter estruturado com a arquitetura MVC (Model-View-Controller) para exibir informações, potencialmente da NASA. O projeto segue os princípios SOLID para garantir um código limpo, escalável e de fácil manutenção.

# Estilo, Design e Funcionalidades

## Versão Inicial

*   **Arquitetura**: MVC (Model-View-Controller).
*   **Estrutura de Pastas**:
    *   `lib/model`: Contém os modelos de dados.
    *   `lib/view`: Contém os widgets da interface do usuário (telas).
    *   `lib/controller`: Contém a lógica de negócios e o estado.
    *   `lib/routes`: Gerencia a navegação e as rotas do aplicativo.
*   **Tema**: O aplicativo utiliza um tema escuro (dark theme) por padrão para uma experiência visual consistente.
*   **Gerenciamento de Rotas**: Um sistema de rotas centralizado em `routes/app_routes.dart` é usado para navegação.
*   **Tela Inicial**: Uma tela inicial (`HomeView`) serve como ponto de entrada da interface do usuário.

# Plano de Implementação Atual

O objetivo é criar a estrutura inicial do projeto Flutter com base na arquitetura MVC.

1.  **Criar Estrutura de Pastas**: Criar as pastas `lib/model`, `lib/view`, `lib/controller` e `lib/routes`.
2.  **Criar Modelo (`nasa_model.dart`)**: Definir a classe `NasaModel` para representar a estrutura de dados.
3.  **Criar Controller (`nasa_controller.dart`)**: Implementar a classe `NasaController` para gerenciar a lógica de negócios.
4.  **Criar View (`home_view.dart`)**: Desenvolver o widget `HomeView` como a tela inicial da aplicação.
5.  **Configurar Rotas (`app_routes.dart`)**: Definir as rotas do aplicativo, começando pela rota da home.
6.  **Atualizar Ponto de Entrada (`main.dart`)**: Modificar o `main.dart` para inicializar o aplicativo com o tema escuro, configurar as rotas e definir `HomeView` como a tela inicial.

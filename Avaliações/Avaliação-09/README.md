# 🔴 Pokédex com Consumo de API REST e ListView Dinâmica - Avaliação 09

Este repositório contém o projeto desenvolvido como parte das atividades práticas da disciplina de **Programação para Dispositivos Móveis II** (`pdmII-262` / `Avaliação-09`).

O projeto implementa uma aplicação **Flutter** funcional focada na integração com APIs REST externas, desserialização de dados JSON e renderização dinâmica de listas.

---

## 🚀 O que o aplicativo faz?

O aplicativo consome dados reais da **PokéAPI** via requisições HTTP `GET`, converte o retorno JSON em objetos tipados em Dart e exibe uma Pokédex interativa em tempo real utilizando `ListView.builder`, com tratamento de estados de carregamento, falhas de rede e atualização manual.

### Principais Funcionalidades
- **Consumo de API REST (`http`):** Requisição assíncrona (`GET`) ao endpoint da PokéAPI (`https://pokeapi.co/api/v2/pokemon?limit=151`) para obtenção da listagem completa da primeira geração.
- **Desserialização e Modelagem de Dados (`Pokemon`):** Conversão estruturada do JSON retornado para instâncias da classe modelo `Pokemon`, extraindo o identificador numérico da URL para carregar os sprites oficiais sem requisições adicionais.
- **Listagem Dinâmica Otimizada (`ListView.builder`):** Renderização sob demanda dos itens visíveis na tela em cards estilizados com sprite, nome formatado e número da Pokédex (`#001` a `#151`).
- **Indicador de Progresso e Tratamento de Erros:** Exibição de `CircularProgressIndicator` durante o carregamento e interface amigável com botão de nova tentativa para cenários de falta de conexão (`SocketException`), tempo limite excedido (`TimeoutException`) ou resposta inválida.
- **Atualização por Gesto (`RefreshIndicator`):** Suporte ao recurso *pull-to-refresh* (puxar para baixo) e botão na `AppBar` para recarregar os dados da API sob demanda.

---

## 🛠️ Tecnologias Utilizadas

- **Flutter Framework** (Material 3 UI)
- **Dart Language**
- **HTTP** (`package:http` - Requisições REST e manipulação de respostas)
- **PokéAPI** (API REST pública para dados e sprites de Pokémon)

---

## 📁 Estrutura do Projeto

```text
Avaliação-09/
├── README.md
└── pokedex_listview_app/
    ├── lib/
    │   ├── models/
    │   │   └── pokemon.dart           # Modelo de dados representando cada Pokémon e fábrica fromJson
    │   ├── services/
    │   │   └── pokemon_service.dart   # Camada de serviço HTTP GET, decodificação JSON e exceções de rede
    │   └── main.dart                  # Ponto de entrada, tela principal (PokemonListScreen) e ListView.builder
    ├── screenshots/                   # Capturas de tela dos estados de carregamento, listagem, erro e atualização
    │   ├── loading.png
    │   ├── lista.png
    │   ├── erro.png
    │   └── refresh.png
    └── pubspec.yaml                   # Dependências (incluindo o pacote http) e configurações do Flutter
```

---

## 📸 Evidências de Execução

| Carregamento | Listagem Dinâmica |
| :---: | :---: |
| ![Carregamento](pokedex_listview_app/screenshots/loading.png) | ![Listagem](pokedex_listview_app/screenshots/lista.png) |

| Tratamento de Erro | Pull-to-Refresh |
| :---: | :---: |
| ![Erro](pokedex_listview_app/screenshots/erro.png) | ![Atualização](pokedex_listview_app/screenshots/refresh.png) |

---

## 🏃 Como Executar o Projeto

Certifique-se de ter o ambiente do Flutter devidamente configurado na sua máquina (`flutter doctor`).

1. No terminal, navegue até a pasta do projeto desta avaliação:
```bash
cd Avaliações/Avaliação-09/pokedex_listview_app
```

2. Instale as dependências do projeto:
```bash
flutter pub get
```

3. Execute a aplicação em um emulador ou dispositivo físico conectado:
```bash
flutter run
```

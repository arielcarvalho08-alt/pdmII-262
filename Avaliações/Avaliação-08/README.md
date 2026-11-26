# 🛒 Carrinho de Compras com Gerenciamento de Estado - Avaliação 08

Este repositório contém o projeto desenvolvido como parte das atividades práticas da disciplina de **Programação para Dispositivos Móveis II** (`pdmII-262` / `Avaliação-08`).

O projeto implementa uma aplicação de e-commerce funcional focada no gerenciamento de estado reativo em **Flutter** utilizando o pacote **Provider**, além de ter sido compilado e executado diretamente em dispositivo físico Android (**moto g22**).

---

## 🚀 O que o aplicativo faz?

O aplicativo simula uma loja virtual completa onde o usuário pode navegar por um catálogo de produtos, adicionar itens ao carrinho, ajustar quantidades em tempo real e finalizar pedidos, mantendo toda a interface sincronizada com o estado da aplicação.

### Principais Funcionalidades
* **Gerenciamento de Estado Reativo (Provider):** Utilização de `ChangeNotifier`, `ChangeNotifierProvider`, `Consumer` e `Provider.of` para atualizar contadores, listas e valores totais instantaneamente sem recarregar telas desnecessariamente.
* **Catálogo de Produtos em Grade (`GridView`):** Exibição visual organizada dos produtos disponíveis (*Notebook Gamer*, *Smartphone Pro*, *Fone Bluetooth* e *Teclado Mecânico*) com imagens, preços formatados e feedback visual imediato via `SnackBar` ao adicionar ao carrinho.
* **Badge Dinâmico na AppBar:** Indicador numérico em tempo real (`Badge`) no ícone do carrinho que reflete a quantidade de produtos distintos adicionados.
* **Tela Interativa do Carrinho:** Controle individual de quantidade (`+` e `-`), remoção rápida por gesto de deslizar (`Dismissible`) e cálculo automático do valor total da compra.
* **Fluxo de Finalização de Compra:** Exibição de diálogo de confirmação (`AlertDialog`) com limpeza automática do estado do carrinho (`cart.clear()`) após a conclusão do pedido.
* **Integração e Execução em Dispositivo Físico:** Compilado via Gradle (`assembleDebug`) e testado nativamente em ambiente Android no dispositivo físico **moto g22**.

---

## 🛠️ Tecnologias Utilizadas

* **Flutter Framework** (Material 3 UI)
* **Dart Language**
* **Provider** (`^6.1.2` - Gerenciamento de Estado)
* **Android SDK & Gradle** (Compilação e depuração USB nativa para Android)

---

## 📁 Estrutura do Projeto

```text
├── android/                             # Ficheiros de configuração e build nativo Android
├── lib/
│   ├── models/
│   │   └── product.dart                 # Modelo de dados representando cada produto (id, name, price, imageUrl)
│   ├── providers/
│   │   └── cart_provider.dart           # Lógica de negócio e gerenciamento de estado (CartProvider e CartItem)
│   ├── screens/
│   │   ├── cart_screen.dart             # Tela de revisão do carrinho, controle de quantidades, remoção e finalização
│   │   └── product_catalog_screen.dart  # Tela inicial com a grade de produtos e o contador na barra superior
│   └── main.dart                        # Ponto de entrada da aplicação e injeção global do ChangeNotifierProvider
└── pubspec.yaml                         # Dependências (incluindo provider: ^6.1.2) e configurações do Flutter
```

---

## 🏃 Como Executar o Projeto

Certifique-se de ter o ambiente do Flutter devidamente configurado na sua máquina (`flutter doctor`).

### 1. Preparar o Dispositivo Físico (Android)
1. No celular, acesse **Configurações > Sobre o telefone**.
2. Toque 7 vezes seguidas em **Número da versão (Build number)** até habilitar o modo desenvolvedor.
3. Acesse **Sistema > Opções do desenvolvedor** e ative a **Depuração USB (USB Debugging)**.
4. Conecte o aparelho ao computador via cabo USB e aceite a permissão de depuração na tela do celular.

### 2. Executar a Aplicação
No terminal, navegue até a pasta desta avaliação:
```bash
cd Avaliações/Avaliação-08
```

Instale as dependências do projeto:
```bash
flutter pub get
```

Verifique se o dispositivo físico foi reconhecido pelo Flutter:
```bash
flutter devices
```

Execute o aplicativo no seu dispositivo físico, emulador ou desktop:
```bash
flutter run
```
*(Caso haja mais de um dispositivo conectado, utilize `flutter run -d <id_do_dispositivo>`).*

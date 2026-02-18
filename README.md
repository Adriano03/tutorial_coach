# Teste Tutorial Coach

Um aplicativo Flutter focado em **tutoriais interativos** para guiar usuários pela interface da aplicação.

## 📱 Sobre o Projeto

O **Teste Tutorial Coach** é um aplicativo mobile desenvolvido em Flutter que demonstra a implementação de dois sistemas de tutoriais populares:

- 🎓 **Tutorial Coach Mark** - Sistema visual de highlight com foco em elementos específicos
- 🎯 **Tutorial** - Sistema simplificado de guia interativa na interface

O aplicativo possui uma tela inicial que permite navegar entre os dois tipos de tutoriais disponíveis.

## 🛠️ Requisitos

- **Flutter**: ^3.7.2
- **Dart**: ^3.7.2
- **Android**: Configure via `android/build.gradle.kts`
- **iOS**: Configure via `ios/Podfile`

## 📦 Dependências Utilizadas

### Tutoriais Interativos
- **`tutorial_coach_mark: ^1.3.0`** - Sistema avançado de tutorial com highlight visual, overlay customizável e múltiplos tipos de foco (circular, retangular, etc.)
- **`tutorial: ^1.0.9`** - Sistema simples e direto de tutoriais com suporte a toque na tela

### Arquitetura
- **`flutter_modular: ^6.3.3`** - Estrutura modular para navegação e organização do código

## 📁 Estrutura do Projeto

```
lib/
├── src/
│   └── modules/
│       └── home/
│           ├── home_view.dart              # Tela inicial com navegação
│           ├── tutorial_view_.dart         # Implementação do tutorial simples
│           └── tutorial_coach_mark_view.dart # Implementação do tutorial avançado
```

## 🚀 Como Iniciar

### 1. Clonar o Repositório

```bash
git clone <seu-repositorio>
cd teste_tutorial_coach
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Executar o Aplicativo

```bash
flutter run
```

Para executar em um dispositivo específico:

```bash
flutter run -d <device_id>
```

## 📚 Funcionalidades

### HomeView - Tela Inicial

A tela inicial exibe dois botões de navegação:
- **"Ir até tutorial"** → Navega para `TutorialCoachMarkView`
- **"Ir até tutorial Coach Mark"** → Navega para `TutorialView`

### TutorialCoachMarkView - Tutorial Coach Mark

Implementação do pacote `tutorial_coach_mark` com:

- **3 itens no bottom navigation** - Demonstra como destacar elementos da barra inferior
- **Múltiplos elementos no body** - Vários botões em diferentes posições (top, center, bottom, left, right)
- **Menu popup** - Exemplo de visualização de menu com tutorial
- **Múltiplos tipos de foco**:
  - `ShapeLightFocus.Circle` - Foco circular
  - `ShapeLightFocus.RRect` - Foco retangular com bordas arredondadas
  
- **Callbacks implementados**:
  - `onFinish()` - Executado ao finalizar o tutorial
  - `onClickTarget()` - Ao clicar no elemento highlight
  - `onClickOverlay()` - Ao clicar fora do elemento
  - `onSkip()` - Ao saltar o tutorial

- **Recursos visuais**:
  - Efeito blur no background: `ImageFilter.blur(sigmaX: 8, sigmaY: 8)`
  - Opacidade do overlay: `opacityShadow: 0.5`
  - Navegação entre etapas: `goTo()`, `previous()`, `next()`

### TutorialView - Tutorial Simples

Implementação do pacote `tutorial` com:

- **3 itens de tutorial** em sequência:
  1. Menu (keyMenu) - Top left
  2. Chat (keyChat) - Top right
  3. Container (keyContainer) - Bottom

- **Características**:
  - Posicionamento customizável: `top`, `bottom`, `left`, `right`
  - Suporte a toque: `touchScreen: true`
  - Diferentes formatos de foco:
    - `ShapeFocus.oval` - Foco oval (itens 1 e 2)
    - `ShapeFocus.square` - Foco quadrado (item 3)
  - Widget customizável para botão "próximo": `widgetNext`

- **Fluxo**:
  - Inicia automaticamente após 200 microsegundos
  - Guia o usuário pela interface de forma sequencial
  - Último item exibe botão "Sair"

## 🎓 Comparação dos Tutoriais

| Aspecto | tutorial_coach_mark | tutorial |
|---------|-------------------|----------|
| **Complexidade** | Alta | Baixa |
| **Customização visual** | Muito alta | Moderada |
| **Efeitos** | Blur, overlay customizável | Simples |
| **Callbacks** | Múltiplos callbacks | Callbacks básicos |
| **Navegação** | Entre steps com método direto | Sequencial automática |
| **Casos de uso** | Apps complexos com muitas features | Onboarding simples |

## 🔧 Exemplos de Uso

### Tutorial Coach Mark

```dart
GlobalKey keyButton = GlobalKey();

// Na build:
ElevatedButton(key: keyButton, onPressed: () {}, child: Text('Clique aqui'))

// Criar target:
TargetFocus(
  identify: "Target 1",
  keyTarget: keyButton,
  contents: [
    TargetContent(
      align: ContentAlign.bottom,
      builder: (context, controller) {
        return Text("Descrição do tutorial", style: TextStyle(color: Colors.white));
      },
    ),
  ],
)
```

### Tutorial Simples

```dart
GlobalKey keyButton = GlobalKey();

// Na build:
IconButton(icon: Icon(Icons.menu), key: keyButton)

// Criar item:
TutorialItem(
  globalKey: keyButton,
  touchScreen: true,
  top: 200,
  left: 50,
  children: [
    Text("Descrição aqui", style: TextStyle(color: Colors.white, fontSize: 20)),
  ],
  shapeFocus: ShapeFocus.oval,
)
```
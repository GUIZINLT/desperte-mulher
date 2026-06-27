# Desperte Mulher

Aplicação web desenvolvida em Flutter com foco em acolhimento, anonimato e avaliação de vulnerabilidade em situações de violência contra a mulher.

## Sobre o projeto

O **Desperte Mulher** é um MVP criado para auxiliar mulheres em situação de vulnerabilidade a compreender melhor seu nível de risco por meio de um questionário estruturado.

O sistema foi projetado para ser:

* **Seguro**
* **Anônimo**
* **Responsivo**
* **Acolhedor**
* **Acessível**

A proposta é oferecer uma experiência simples e humanizada, permitindo que a usuária responda perguntas e visualize uma análise inicial da sua situação.

---

## Funcionalidades

* Tela inicial acolhedora
* Questionário dividido em 3 páginas
* 12 perguntas com pesos diferentes
* 4 alternativas por pergunta
* Validação obrigatória antes de avançar
* Barra de progresso dinâmica
* Persistência de respostas ao navegar entre páginas
* Cálculo automático de risco
* Resultado final com classificação de risco
* Pontuação por categorias
* Botão de saída segura
* Reinício da avaliação

---

## Categorias analisadas

O sistema analisa fatores como:

* Vulnerabilidade
* Ameaças
* Dependência financeira
* Impacto psicológico
* Violência física
* Rede de apoio social

---

## Tecnologias utilizadas

* Flutter
* Dart
* Material Design 3
* JSON Mock
* Arquitetura baseada em Widgets + Models + Services

---

## Estrutura do projeto

```text
lib/
├── Models/
├── Screens/
│   ├── welcome/
│   ├── Quiz/
│   └── result/
├── core/
│   ├── risk/
│   ├── theme/
│   └── widgets/
├── common/
└── main.dart
```

---

## Fluxo da aplicação

```text
WelcomePage
↓
QuizPage (3 páginas)
↓
RiskCalculator
↓
ResultPage
↓
Sair com segurança / Refazer avaliação
```

---

## Como executar

Clone o projeto:

```bash
git clone https://github.com/GUIZINLT/desperte-mulher
```

Entre na pasta:

```bash
cd desperte-mulher
```

Instale as dependências:

```bash
flutter pub get
```

Execute:

```bash
flutter run -d chrome
```

---

## Objetivo social

Este projeto possui impacto social real e foi desenvolvido com foco em proteção, acolhimento e apoio à mulher em situação de vulnerabilidade.

A proposta busca transformar respostas em informação útil para facilitar encaminhamentos e fortalecer redes de proteção.

---

## Status do projeto

MVP funcional finalizado.

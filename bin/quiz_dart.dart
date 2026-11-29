import 'dart:io';

// Lista que armazena as perguntas do nosso quiz.
List<Map<String, dynamic>> perguntas = [
  {
    'pergunta': 'Em que ano o Brasil conquistou seu quinto titulo mundial?',
    'alternativas': ['A) 1994', 'B) 1998', 'C) 2002', 'D) 2006'],
    'resposta': 'C',
  },
  {
    'pergunta': 'Em que ano a Argentina conquistou sua terceira Copa?',
    'alternativas': ['A) 2014', 'B) 2018', 'C) 2020', 'D) 2022'],
    'resposta': 'D',
  },
  {
    'pergunta': 'Em que ano a Alemanha sediou a Copa do Mundo pela ultima vez?',
    'alternativas': ['A) 1998', 'B) 2002', 'C) 2006', 'D) 2010'],
    'resposta': 'C',
  },
  {
    'pergunta': 'Em que ano a Africa do Sul sediou a Copa do Mundo?',
    'alternativas': ['A) 2002', 'B) 2006', 'C) 2010', 'D) 2014'],
    'resposta': 'C',
  },
  {
    'pergunta': 'Em que ano o Brasil sediou a Copa do Mundo pela ultima vez?',
    'alternativas': ['A) 2006', 'B) 2010', 'C) 2014', 'D) 2018'],
    'resposta': 'C',
  },
];

// Função para receber uma resposta válida.
String lerResposta() {
  while (true) {
    stdout.write('Digite A, B, C ou D: ');

    String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';

    if (['A', 'B', 'C', 'D'].contains(resposta)) {
      return resposta;
    }

    print('Resposta invalida! Digite apenas A, B, C ou D.');
  }
}

// Função principal do jogo.
void main() {
  int pontos = 0;

  print('================================');
  print('       QUIZ DOS CAMPEOES');
  print('         COPA DO MUNDO');
  print('================================');

  // Identificação do jogador.
  stdout.write('\nDigite seu nome: ');
  String nome = stdin.readLineSync()?.trim() ?? '';

  while (nome.isEmpty) {
    print('O nome nao pode ficar vazio!');
    stdout.write('Digite seu nome: ');
    nome = stdin.readLineSync()?.trim() ?? '';
  }

  print('\nSeja bem-vindo, $nome!');
  print('Vamos testar seus conhecimentos sobre as Copas!\n');

  // Repetição para apresentar todas as perguntas.
  for (int i = 0; i < perguntas.length; i++) {
    print('--------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(perguntas[i]['pergunta']);

    // Apresenta as quatro alternativas.
    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    // Recebe e verifica a resposta.
    String respostaJogador = lerResposta();

    if (respostaJogador == perguntas[i]['resposta']) {
      print('Parabens! Voce acertou!');
      pontos++;
    }else {
  print('Que pena! Voce errou.');

  String respostaCorreta = perguntas[i]['resposta'];
  int indiceCorreto = 'ABCD'.indexOf(respostaCorreta);

  print('A resposta correta era: ${perguntas[i]['alternativas'][indiceCorreto]}');
}
  }

  // Apresenta a pontuação final.
  print('\n================================');
  print('          RESULTADO FINAL');
  print('================================');

  print('Jogador: $nome');
  print('Pontuacao: $pontos de ${perguntas.length} perguntas.');

  // Mensagens de acordo com o desempenho.
  if (pontos == 5) {
    print('Excelente! Voce e um campeao!');
  } else if (pontos >= 3) {
    print('Muito bem! Voce conhece bastante futebol!');
  } else {
    print('Continue estudando a historia das Copas!');
  }

  print('================================');
  print('Obrigado por jogar, $nome!');
}
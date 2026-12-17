import 'package:ifmoldes/molde.dart';
import 'package:ifmoldes/medidas.dart';

final List<MoldeBase> moldesExemplo = [
  MoldeBase(
    modelo: 'Saia Reta',
    modelista: "Edson Bottini",
    referencia: "S2020",
    imagem: "assets/moldes/saia_reta/saia_reta__Principal.png",
    tabelaPadrao: TabelaDeMedidas({
      MedidasPadrao.quadril: 100,
      MedidasPadrao.cintura: 88,
      MedidasPadrao.alturaDoQuadril: 19,
      'Altura da saia': 54,
    }),
    partes: [
      Parte(
        nome: "Frente",
        quantidade: 1,
        imagem: 'assets/moldes/saia_reta/saia_reta__Frente.png',
        passos: [
          Passo(
            descricao:
                "Traçar uma reta do Ponto 1 ao Ponto 2",
            divisor: 4,
            incremento: 1,
            medida: MedidasPadrao.quadril
          ),
          Passo(
            descricao:
                "Traçar uma reta do Ponto 1 ao Ponto 3 do Ponto 2 ao Ponto 4 e unir o Ponto 3 ao Ponto 4",
            incremento: 1.5,
            medida: 'Altura da saia'
          ),
          Passo(
            descricao: "Marcar do Ponto 1 ao Ponto 5",
            divisor: 4,
            incremento: 1,
            medida: MedidasPadrao.cintura
          ),
          Passo(
            descricao:
                "Marcar do Ponto 1 ao 7 e do Ponto 2 ao 6",
                medida: MedidasPadrao.alturaDoQuadril
          ),
        ],
      ),
      Parte(
        nome: "Costas",
        quantidade: 2,
        imagem: 'assets/moldes/saia_reta/saia_reta__Costas.png',
        passos: [
          Passo(
            descricao: "Traçar uma reta do Ponto 1 ao Ponto 2",
            divisor: 4,
            incremento: 1,
            medida: MedidasPadrao.quadril
          ),
          Passo(
            descricao: "Traçar uma reta do Ponto 1 ao 3 e do 2 ao 4 e unir o Ponto 3 ao 4",
            medida: 'Altura da saia',
            incremento: 2,
          ),
          Passo(
            descricao: "Marcar do Ponto 1 ao 5",
            medida: MedidasPadrao.cintura,
            divisor: 4,
            incremento: 1,
          ),
          Passo(
            descricao: "Marcar do Ponto 1 ao 7 e do Ponto 2 ao 6",
            medida: MedidasPadrao.alturaDoQuadril,
          ),
          Passo(
            descricao: "Ligar o Ponto 6 ao 7",
          ),
          Passo(
            descricao: "Marcar o Ponto 1 ao 8",
            incremento: 2,
          ),
          Passo(
            descricao: "PENCE = Marcar o centro entre o Ponto 1 e o Ponto 2 e marcar 3cm e comprimento 12 cm",
          ),
        ],
      ),
      Parte(
        nome: "Cós",
        quantidade: 1,
        imagem: 'assets/moldes/saia_reta/saia_reta__Cos.png',
        passos: [
          Passo(
            descricao: 'Ponto 1 ao Ponto 2',
            medida: MedidasPadrao.cintura,
            incremento: 2,
          ),
          Passo(
            descricao: 'Ponto 1 ao 3 e 2 ao 4',
            incremento: 6,
          ),
        ]
      ),
    ],
  ),
MoldeBase(
  modelo: 'Calça Jeans',
  modelista: "Ana Silva",
  referencia: "C2020",
  imagem: "assets/moldes/calça/calça.png",
  tabelaPadrao: TabelaDeMedidas({
    MedidasPadrao.quadril: 106,
    MedidasPadrao.cintura: 90,
    'Comprimento total': 130,
    MedidasPadrao.alturaDoGancho: 25,
    MedidasPadrao.alturaDoJoelho: 55,
    'Boca da barra': 32,
  }),
  partes: [
    Parte(
      nome: "Frente",
      quantidade: 2,
      imagem: "assets/moldes/calça/calça1.png",
      passos: [
        Passo(
          descricao: "Ligar em uma reta do Ponto 1 ao Ponto 2",
          medida: MedidasPadrao.quadril,
          divisor: 4,
          incremento: 2,
        ),
        Passo(
          descricao:
              "Ligar em uma reta perpendicular do Ponto 1 ao 3 e do Ponto 2 ao 4",
          medida: 'Comprimento total',
        ),
        Passo(
          descricao: "Marcar o Ponto 5 a partir do Ponto 1",
          medida: MedidasPadrao.cintura,
          divisor: 4,
          incremento: 5,
        ),
        Passo(
          descricao: "Marcar o Ponto 6 e 7 a partir dos Pontos 1 e 2",
          medida: MedidasPadrao.alturaDoGancho,
        ),
        Passo(
          descricao: "A partir do Ponto 7 marcar o Ponto 8",
          medida: MedidasPadrao.quadril,
          divisor: 20,
        ),
        Passo(
          descricao: "A partir dos Pontos 6 e 7 marcar os Pontos 9 e 10",
          medida: MedidasPadrao.alturaDoJoelho,
        ),
        Passo(
          descricao:
              "Medir do Ponto 6 ao 8, marcar o centro e traçar perpendicular entre os Pontos 1 e 2",
        ),
        Passo(
          descricao:
              "A partir da marcação central entre os Pontos 3 e 4, dividir metade de cada lado",
          medida: 'Boca da barra',
          divisor: 2,
          incremento: 2,
        ),
        Passo(
          descricao:
              "A partir do Ponto 1 puxar 5 cm para fora e indo para o Ponto 7 marcar 20 cm",
          incremento: 5,
        ),
      ],
    ),
    Parte(
      nome: "Costas",
      quantidade: 2,
      imagem: "assets/moldes/calça/calça2.png",
      passos: [
        Passo(
          descricao: "Ligar em uma reta do Ponto 1 ao Ponto 2",
          medida: MedidasPadrao.quadril,
          divisor: 4,
          incremento: 2,
        ),
        Passo(
          descricao:
              "Ligar em uma reta perpendicular do Ponto 1 ao 3 e do Ponto 2 ao 4",
          medida: 'Comprimento total',
        ),
        Passo(
          descricao: "Marcar o Ponto 5 a partir do Ponto 1",
          medida: MedidasPadrao.cintura,
          divisor: 4,
          incremento: 5,
        ),
        Passo(
          descricao: "Marcar o Ponto 6 e 7 a partir dos Pontos 1 e 2",
          medida: MedidasPadrao.alturaDoGancho,
        ),
        Passo(
          descricao: "A partir do Ponto 6 marcar o Ponto 8",
          medida: MedidasPadrao.quadril,
          divisor: 10,
        ),
        Passo(
          descricao: "A partir dos Pontos 6 e 7 marcar os Pontos 9 e 10",
          medida: MedidasPadrao.alturaDoJoelho,
        ),
        Passo(
          descricao:
              "Medir do Ponto 6 ao 8, marcar o centro e traçar perpendicular entre os Pontos 1 e 2",
        ),
        Passo(
          descricao:
              "A partir da marcação central entre os Pontos 3 e 4, dividir metade de cada lado",
          medida: 'Boca da barra',
          divisor: 2,
          incremento: 2,
        ),
        Passo(
          descricao:
              "PENCE = Marcar entre o Ponto 1 ao 2, dividir 1,5 cm para cada lado e puxar 10 cm para baixo",
        ),
      ],
    ),
  ],
),
MoldeBase(
    modelo: 'Camiseta',
    modelista: "Bruno Souza",
    referencia: "C2020",
    imagem: "assets/exemplo.png",
    tabelaPadrao: TabelaDeMedidas({
      MedidasPadrao.busto: 96,
      MedidasPadrao.comprimentoCorpoFrente: 68,
      MedidasPadrao.comprimentoCorpoCostas: 70,
      MedidasPadrao.ombro: 14,
      MedidasPadrao.cavaFrente: 22,
      MedidasPadrao.comprimentoDaManga: 20,
      MedidasPadrao.circunferenciaDoBraco: 32,
    }),
    partes: [
      Parte(
        nome: "Exemplo",
        quantidade: 1,
        imagem: "assets/exemplo.png",
        passos: [],
      ),
    ],
  ),
MoldeBase(
    modelo: 'Vestido',
    modelista: "Carla Santos",
    referencia: "V2020",
    imagem: "assets/exemplo.png",
    tabelaPadrao: TabelaDeMedidas({
      MedidasPadrao.busto: 92,
      MedidasPadrao.cintura: 74,
      MedidasPadrao.quadril: 100,
      MedidasPadrao.alturaDoBusto: 26,
      MedidasPadrao.separacaoDoBusto: 19,
      MedidasPadrao.alturaDoQuadril: 20,
      MedidasPadrao.comprimentoCorpoFrente: 44,
      MedidasPadrao.ombro: 12,
    }),
    partes: [
      Parte(
        nome: "Exemplo",
        quantidade: 1,
        imagem: "assets/exemplo.png",
        passos: []
      ),
    ],
  ),
MoldeBase(
  modelo: 'Short',
  modelista: "Daniel Araújo",
  referencia: "S2020",
  imagem: "assets/moldes/short/short.png",
  tabelaPadrao: TabelaDeMedidas({
    MedidasPadrao.quadril: 100,
    MedidasPadrao.cintura: 78,
    MedidasPadrao.alturaDoGancho: 28,
    MedidasPadrao.alturaDoQuadril: 20,
    MedidasPadrao.circunferenciaDaCoxa: 56,
  }),
  partes: [
    Parte(
      nome: "Frente",
      quantidade: 2,
      imagem: "assets/moldes/short/short_frente.png",
      passos: [
        Passo(
          descricao: "Ligar o Ponto 1 ao Ponto 2",
          medida: MedidasPadrao.quadril,
          divisor: 4,
          incremento: 1,
        ),
        Passo(
          descricao: "Ligar o Ponto 1 ao 3 e Ponto 2 ao 4",
          medida: MedidasPadrao.alturaDoGancho,
          incremento: 12,
        ),
        Passo(
          descricao: "Marcar o Ponto 5 a partir do Ponto 1",
          medida: MedidasPadrao.cintura,
          divisor: 4,
          incremento: 1,
        ),
        Passo(
          descricao: "Marcar os Pontos 6 e 7 a partir dos Pontos 1 e 2",
          medida: MedidasPadrao.alturaDoQuadril,
        ),
        Passo(
          descricao: "Marcar os Pontos 8 e 9 a partir dos Pontos 1 e 2",
          medida: MedidasPadrao.alturaDoGancho,
        ),
        Passo(
          descricao: "Ligar o Ponto 9 ao 10",
          medida: MedidasPadrao.quadril,
          divisor: 16,
        ),
        Passo(
          descricao:
              "Obs.: Ligar com o Ponto 3 no cálculo dos pontos entre 9 e 11; na linha do Ponto 3 recuar 2 cm; na cintura colocar 1,5 cm abaixo do Ponto 1",
        ),
      ],
    ),
    Parte(
      nome: "Costas",
      quantidade: 2,
      imagem: "assets/moldes/short/short_costas.png",
      passos: [
        Passo(
          descricao: "Ligar o Ponto 9 ao 11",
          medida: MedidasPadrao.quadril,
          divisor: 8,
        ),
        Passo(
          descricao: "Ligar o Ponto 1 ao Ponto 2",
          medida: MedidasPadrao.quadril,
          divisor: 4,
          incremento: 2,
        ),
        Passo(
          descricao: "Marcar o Ponto 5 a partir do Ponto 1",
          medida: MedidasPadrao.cintura,
          divisor: 4,
          incremento: 5,
        ),
        Passo(
          descricao: "Obs.: A partir do Ponto 2 entrar para dentro 2 cm e para cima 3 cm",
        ),
        Passo(
          descricao:
              "Obs.: Se necessário uma pence, marcar 10 cm a partir do Ponto 2, marcar 3 cm de largura e 10 cm no comprimento",
        ),
      ],
    ),
  ],
),
];
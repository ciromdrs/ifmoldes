## Tecnologias utilizadas
Utilizamos a linguagem de programação Dart juntamente com o framework Flutter, utilizado com o módulo `flutter/material.dart`.

## Entidades
### TabelasDeMedidas
Representam tabelas que armazenam valores correspondentes a medidas em pares  chave-valor
##### Colunas:
- id INT
- get nome STRING(80)
- dataCriacao DATETIME
- ultimaModificacao DATETIME
- tabela TabelaDeMedidas
>A coluna `dataCriacao` é configurada para receber a data e hora atuais como valor padrão

>`TabelaDeMedidas` é uma `extension type` de `Map<String, double>` definida em `ifmoldes/ifmoldes/lib/medidas.dart`

### Moldes
Representam a modelagem de uma peça de roupa; as modelagens são divididas em partes com passo-a-passo e representações visuais
##### Colunas:
- id INT
- modelo STRING(80)
- modelista STRING(80)
- referencia STRING(12)
- imagem STRING
- medidasPadrao TabelaDeMedidas

### Partes
Representam as partes das modelagens
##### Colunas:
- id INT
- nome STRING(80)
- quantidade_cortes INT,
- imagem STRING,
- molde INT

### Passos
Representam os passos que formam o passo-a-passo de cada parte de modelagem
##### Colunas:
- id INT
- descricao TEXT
- medida INT
- divisor FLOAT
- incremento FLOAT
- parte INT

## Arquitetura e Estrutura de Pastas
Organizamos o código dividindo a inicialização da aplicação e as telas em arquivos isolados (lib/screens/), garantindo facilidade para manutenção e expansão modular:

```
ifmoldes/
├── ifmoldes/
│   ├── lib/
│   │   ├── components/
│   │   |   └── pattern_card.dart
│   │   ├── example/
│   │   |   └── moldes.dart
│   │   ├── data/
│   │   |   ├── database/
|   |   |   |   ├── app_database.dart
|   |   |   |   ├── app_database.g.dart
|   |   |   |   └── daos/
|   |   |   |       ├── ifmoldes_dao.dart
|   |   |   |       └── ifmoldes_dao.g.dart
│   │   |   └── repositories/
|   |   |   |   └── ifmoldes_repository.dart
│   │   ├── screens/
│   │   |   └── home_screen.dart
|   ├── assets/
|   |   ├── icons/
|   |   └── logo.png
|   ├── android/
|   ├── macos/
|   ├── windows/
|   ├── ...
|   ├── .gitignore
|   ├── build.yaml
|   └── pubspec.yaml
├── .gitignore
├── DOCS.md
├── LICENSE
├── PRIVACY_POLICY.md
└── README.md
```

### Descrição dos diretórios
`ifmoldes/`: raiz do projeto

`ifmoldes/ifmoldes/`: diretório principal do projeto; acomoda os arquivos de código, ativos e configurações

`ifmoldes/ifmoldes/lib/`: armazena o código principal do projeto; todos os arquivos .dart do projeto devem estar dentro deste diretório, e todos os seus arquivos possuem esta extensão

`ifmoldes/ifmoldes/lib/components/`: armazena os arquivos responsáveis pela criação de componentes reutilizáveis, usados para evitar repetição de código

`ifmoldes/ifmoldes/lib/example/data/`: guarda os arquivos referentes à conexão com o banco de dados

`ifmoldes/ifmoldes/lib/example/screens/`: guarda os arquivos responsáveis pela criação dos widgets de tela

`ifmoldes/ifmoldes/assets/`: responsável por guardar os ativos da aplicação (imagens, SVGs, etc.)

>As pastas android, web, macos etc. referem-se ao funcionamento do Flutter nas diferentes plataformas

## Consultas no banco de dados
A conexão com o banco de dados foi feita com a biblioteca Drift ([acesse a documentação aqui](https://drift.simonbinder.eu/)), que utiliza o mecanismo de DAO (Data Access Object).

O DAO funciona com base na implementação de classes que concentram métodos que realizam comandos no banco de dados, como `SELECT`, `INSERT` e `UPDATE`.

Um conjunto de moldes padrão é inserido automaticamente no banco de dados.

## 3. Sistema de Design e Temas (main.dart)

Material 3: Habilitado globalmente.

## Home e Navegação (home_screen.dart)

**Header / AppBar**: Customizada via PreferredSize; acomoda a logo, botão para página de "sobre" e barra de pesquisa.

**Grid Dinâmico (GridView.builder)**: Renderiza as categorias de moldes (Camiseta, Calça, Saia, Vestido, Short).

**Feedback Visual**: Implementado o componente interno _AnimatedCategoryCard usando AnimatedScale, que aplica um efeito de compressão (micro-escala de 0.95) durante o evento de clique.

**Alternância**: métodos `conteudoTelaMoldes()` e `conteudoTelaMedidas()` que retornam records (`body`, `fab`), usados para reconstruir a página a cada vez que um link de navegação é acionado na barra inferior (`navigationBar`)

## Tela de Entrada de Medidas (pattern_screen.dart)

Estrutura Visual: Projetada para ser totalmente genérica e desacoplada de regras de negócio específicas por enquanto.

Acordeão de Medidas (ExpansionTile): Agrupa os inputs numéricos de forma retrátil. Os campos de texto utilizam o parâmetro suffixText: 'cm' e tratamento de atualização de estado em tempo real para limpeza (clear()).

Conformidade com Flutter Atualizado: Substituído o uso de .withOpacity() por withValues(alpha: 0.1) nas bordas (OutlineInputBorder) para evitar alertas de depreciação na compilação.

Listagem de Perfis de Medidas (ListView.separated): Estrutura criada com ListTile para exibição de históricos de clientes ou perfis salvos no dispositivo.

Call to Action (CTA): Botão fixo "Gerar Molde" no rodapé, pronto para receber a lógica de renderização/cálculo do molde.

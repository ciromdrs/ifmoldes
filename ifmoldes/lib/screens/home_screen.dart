import 'package:diacritic/diacritic.dart';
import 'package:material_ui/material_ui.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:drift/drift.dart';

import 'package:ifmoldes/components/pattern_card.dart';
import 'package:ifmoldes/example/medidas.dart';
import 'package:ifmoldes/example/moldes.dart';
import 'package:ifmoldes/data/database/app_database.dart';
import 'package:ifmoldes/data/database/daos/moldes_dao.dart';
import 'package:ifmoldes/data/repositories/moldes_repository.dart';
import 'package:ifmoldes/data/repositories/medidas_repository.dart';
import 'package:ifmoldes/screens/medida_screen.dart';
import 'package:ifmoldes/screens/pattern_screen.dart';
import 'package:ifmoldes/screens/sobre_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controle de estado e navegação
  final AppDatabase db = AppDatabase(driftDatabase(name: 'ifmoldes', web: DriftWebOptions(
    sqlite3Wasm: Uri.parse('sqlite3.wasm'),
    driftWorker: Uri.parse('drift_worker.js')
  )));
  late MoldesRepository moldesRepository;
  late MedidasRepository medidasRepository;

  int navbarIndex = 0;
  final List<Molde> moldes = [];
  late List<TabelaDeMedidasModel> medidas;
  String searchBarQuery = '';

  @override
  initState() {
    super.initState();
    moldesRepository = MoldesRepository(db.moldesDAO);
    medidasRepository = MedidasRepository(db.tabelaDeMedidasDao);

    // Inserir os moldes de moldesExemplo no banco de dados
    // inserirMoldesExemplo()

    // Adicionar os moldes salvos no banco à variável moldes
    // .then((_) => obterMoldes());
    obterMoldes();
  }

  // Future<void> inserirMoldesExemplo() async {
  //   for (final molde in moldesExemplo) {
  //     await repository.insertMolde(MoldesCompanion(
  //       modelo:        Value(molde.modelo),
  //       modelista:     Value(molde.modelista),
  //       referencia:    Value(molde.referencia),
  //       imagem:        Value(molde.imagem),
  //       medidasPadrao: Value(molde.tabelaPadrao),
  //     ));
  //   }
  // }

  Future<void> obterMoldes() async {
    final List<Molde> moldesObtidos = await moldesRepository.obterMoldes();

    if (!mounted) {
      return;
    }

    setState(() {
      moldes.clear();
      for (final molde in moldesObtidos) {
        moldes.add(molde);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const toolbarBaseHeight = 56.0;
    const toolbarBottomPadding = 8.0;
    final theme = Theme.of(context);

    // TODO: Adicionar medidas carregadas do banco
    medidas = tabelaModelsExemplo;

    final conteudo = [
      conteudoTelaMoldes(context: context),
      conteudoTelaMedidas(context: context),
    ][navbarIndex];

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      extendBody: true,
      // Barra Superior
      appBar: AppBar(
        title: Image.asset('assets/logo.png', height: 24,),
        automaticallyImplyLeading: false,
        automaticallyImplyActions: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SobreScreen()),
              );
            },
            icon: Icon(Icons.question_mark),
            tooltip: 'Sobre',
          ),
        ],
        bottom: AppBar(
          automaticallyImplyLeading: false,
          title: Padding(
            // Empurra a barra de busca um pouco para cima
            padding: const EdgeInsets.only(bottom: toolbarBottomPadding),
            child: SearchBar(
              shadowColor: WidgetStatePropertyAll(Colors.transparent),
              onChanged: (newQuery) {
                setState(() {
                  searchBarQuery = newQuery;
                });
              },
              hintText: 'Buscar',
            ),
          ),
          // Necessário para não cortar o conteúdo da barra de busca
          toolbarHeight: toolbarBaseHeight + toolbarBottomPadding,
        ),
      ),
      // Corpo principal com rolagem ativada
      body: SingleChildScrollView(
        padding:
            EdgeInsets.symmetric(horizontal: 16) + EdgeInsets.only(bottom: 16),
        child: conteudo.body,
      ),
      // Barra Inferior
      bottomNavigationBar: _navbar(context, selectedIndex: navbarIndex),
      // Botão de ação flutuante (FAB)
      floatingActionButton: conteudo.fab,
    );
  }

  ({Widget body, StatelessWidget? fab}) conteudoTelaMoldes({
    required BuildContext context,
  }) {
    final GridMoldes gridMoldes = GridMoldes(
      moldes: moldes,
      query: searchBarQuery,
      repository: moldesRepository
    );
    return (body: gridMoldes, fab: null);
  }

  ({Widget body, StatelessWidget? fab}) conteudoTelaMedidas({
    required BuildContext context,
  }) {
    return (
      body: TabelaDeMedidasModelListView(
        tabelas: tabelaModelsExemplo,
        query: searchBarQuery,
        repository: medidasRepository
      ),
      fab: FloatingActionButton(
        tooltip: 'Registrar medida',
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MedidaScreen(medidaModels: medidas, repository: medidasRepository),
            ),
          );
        },
      ),
    );
  }

  NavigationBar _navbar(BuildContext context, {required int selectedIndex}) {
    return NavigationBar(
      maintainBottomViewPadding: true,
      selectedIndex: selectedIndex,
      onDestinationSelected: (int index) {
        setState(() {
          navbarIndex = index;
        });
      },
      elevation: 1,
      destinations: [
        NavigationDestination(
          icon: ImageIcon(AssetImage('assets/icons/apparel_outlined.png')),
          selectedIcon: ImageIcon(AssetImage('assets/icons/apparel_filled.png')),
          label: 'Moldes',
        ),
        NavigationDestination(
          icon: Icon(Icons.design_services_outlined),
          selectedIcon: Icon(Icons.design_services_sharp),
          label: 'Medidas',
        ),
      ],
    );
  }
}

class GridMoldes extends StatelessWidget {
  final List<Molde> moldes;
  final String query;
  final MoldesRepository repository;

  const new({super.key, required this.moldes, required this.query, required this.repository});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      maxCrossAxisExtent: 200,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: .8,
      children: moldes
          .where(
            (Molde molde) =>
                removeDiacritics(molde.modelo.toLowerCase())
                    .contains(removeDiacritics(query.toLowerCase())),
          )
          .map(
            (e) => AnimatedPatternCard(
              molde: e,
              onTap: () {
                // Navegação para a PatternScreen passando o nome da categoria
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PatternScreen(e, repository)),
                );
              },
            ),
          )
          .toList(),
    );
  }
}

const appTitleWidget = Row(
  children: [
    Baseline(
      // Este baseline compensa a diferença de altura entre as fontes
      baseline: 20,
      baselineType: TextBaseline.alphabetic,
      child: Text(
        'IF',
        style: TextStyle(
          color: Color.fromARGB(255, 101, 101, 101),
          fontWeight: FontWeight.w600,
          fontFamily: 'Open Sans',
        ),
      ),
    ),
    Text(
      'Moldes',
      style: TextStyle(
        color: Color.fromARGB(255, 50, 160, 65),
        fontWeight: FontWeight.bold,
        fontFamily: 'Outfit',
      ),
    ),
  ],
);

class TabelaDeMedidasModelListView extends StatelessWidget {
  final List<TabelaDeMedidasModel> tabelas;
  final String query;
  final MedidasRepository repository;

  const new({super.key, required this.tabelas, required this.query, required this.repository});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: tabelaModelsExemplo
          .where(
            (TabelaDeMedidasModel t) =>
                removeDiacritics(t.nome.toLowerCase())
                    .contains(removeDiacritics(query.toLowerCase())),
          )
          .map(
            (t) => ListTile(
              title: Text(t.nome),
              leading: Icon(Icons.design_services_outlined),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MedidaScreen(
                      medidaModels: [] /*medidasBase*/,
                      editModel: t,
                      repository: repository
                    ),
                  ),
                );
              },
            ),
          )
          .toList(),
    );
  }
}

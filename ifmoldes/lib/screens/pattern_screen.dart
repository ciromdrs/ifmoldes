import 'package:material_ui/material_ui.dart';
import 'package:ifmoldes/components/form_medidas.dart';

import 'package:ifmoldes/components/back_bar.dart';
import 'package:ifmoldes/components/parte_molde.dart';

import 'package:ifmoldes/data/database/app_database.dart';
import 'package:ifmoldes/data/repositories/moldes_repository.dart';

class PatternScreen extends StatefulWidget {
  final Molde molde;
  final MoldesRepository repository;

  const PatternScreen(this.molde, this.repository, {super.key});

  @override
  State<PatternScreen> createState() => PatternScreenState();
}

class PatternScreenState extends State<PatternScreen> {
  final Map<String, TextEditingController> controllers = {};
  late Molde molde;
  final List<Map<String, dynamic>> partes = [];
  late MoldesRepository repository;

  @override
  initState() {
    super.initState();
    molde = widget.molde;
    repository = widget.repository;
    definirPartes();
  }

  void definirPartes() async {
    final List<Parte> parteObjetos = await repository.partesDoMolde(molde.id);
    final List<Map<String, dynamic>> pares = [];

    for (final objeto in parteObjetos) {
      final List<Passo> passos = await repository.passosDaParte(objeto.id);
      pares.add({
        'parte': objeto,
        'passos': passos
      });
    }
    
    if (!mounted) {
      return;
    }

    setState(() {
      for (final par in pares) {
        partes.add(par);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final backBar = BackBar(title: molde.modelo, context: context);
    final parteWidgets = partes
        .map((objeto) => ParteWidget(objeto['parte'], molde.medidasPadrao, controllers, repository, objeto['passos']))
        .toList();

    return Scaffold(
      appBar: backBar,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: FormMedidas(molde.medidasPadrao, controllers),
            ),
            ...parteWidgets.map(
              (parte) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                child: parte,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
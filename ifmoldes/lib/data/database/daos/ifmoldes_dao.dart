import 'package:drift/drift.dart';
import 'package:ifmoldes/data/database/app_database.dart';

part 'ifmoldes_dao.g.dart';

/// Classe para utilização do DAO (Data Access Object)
@DriftAccessor(tables: [TabelasDeMedidas, Moldes, Partes, Passos])
class IFMoldesDAO extends DatabaseAccessor<AppDatabase> with _$IFMoldesDAOMixin {
  IFMoldesDAO(super.db);

  Future<List<Molde>> obterMoldes() async {
    return (select(moldes)).get();
  }

  Future<List<Parte>> partesDoMolde(int moldeId) async {
    return (select(partes)..where((tbl) => tbl.molde.equals(moldeId))).get();
  }

  Future<List<Passo>> passosDaParte(int parteId) async {
    return (select(passos)..where((tbl) => tbl.parte.equals(parteId))).get();
  }

  Future<int> insertMolde(MoldesCompanion entry) async {
    return into(moldes).insert(entry);
  }
}
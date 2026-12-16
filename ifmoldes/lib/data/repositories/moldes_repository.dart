import 'package:ifmoldes/data/database/app_database.dart';
import 'package:ifmoldes/data/database/daos/moldes_dao.dart';

/// Repositório que concentra métodos de operação no banco de dados implementadas no DAO
class MoldesRepository {
  final MoldesDAO _dao;

  MoldesRepository(this._dao);

  Future<List<Molde>> obterMoldes() {
    return _dao.obterMoldes();
  }

  Future<List<Parte>> partesDoMolde(int moldeId) {
    return _dao.partesDoMolde(moldeId);
  }

  Future<List<Passo>> passosDaParte(int parteId) {
    return _dao.passosDaParte(parteId);
  }

  Future<int> insertMolde(MoldesCompanion entry) {
    return _dao.insertMolde(entry);
  }
}
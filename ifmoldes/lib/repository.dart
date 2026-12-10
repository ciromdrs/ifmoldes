import 'package:ifmoldes/models.dart';
import 'package:ifmoldes/dao.dart';

class DataRepository {
  final DataAccessor _dao;

  DataRepository(this._dao);

  Future<List<Molde>> obterMoldes() {
    return  _dao.obterMoldes();
  }

  Future<List<Parte>> partesDoMolde(int moldeId) {
    return _dao.partesDoMolde(moldeId);
  }

  Future<List<Passo>> passosDaParte(int parteId) {
    return _dao.passosDaParte(parteId);
  }
}
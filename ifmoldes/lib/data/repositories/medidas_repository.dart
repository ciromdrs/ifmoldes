import 'package:ifmoldes/data/database/app_database.dart';
import 'package:ifmoldes/data/database/daos/medidas_dao.dart';

class MedidasRepository {
  final TabelaDeMedidasDao _dao;

  MedidasRepository(this._dao);

  Future<List<TabelasDeMedida>> obterMedidas() async {
    return _dao.obterMedidas();
  }

  Future<int> insertMedida(TabelasDeMedidasCompanion entry) async {
    return _dao.insertMedida(entry);
  }
}
import 'package:drift/drift.dart';
import 'package:ifmoldes/data/database/app_database.dart';

part 'medidas_dao.g.dart';

/// Classe para utilização do DAO (Data Access Object)
@DriftAccessor(tables: [TabelasDeMedidas])
class TabelaDeMedidasDao extends DatabaseAccessor<AppDatabase> with _$TabelaDeMedidasDaoMixin {
  TabelaDeMedidasDao(super.db);

  Future<List<TabelasDeMedida>> obterMedidas() async {
    return (select(tabelasDeMedidas)).get();
  }

  Future<int> insertMedida(TabelasDeMedidasCompanion entry) async {
    return into(tabelasDeMedidas).insert(entry);
  }
}
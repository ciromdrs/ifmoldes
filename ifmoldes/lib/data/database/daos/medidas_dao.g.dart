// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medidas_dao.dart';

// ignore_for_file: type=lint
mixin _$TabelaDeMedidasDaoMixin on DatabaseAccessor<AppDatabase> {
  $TabelasDeMedidasTable get tabelasDeMedidas =>
      attachedDatabase.tabelasDeMedidas;
  TabelaDeMedidasDaoManager get managers => TabelaDeMedidasDaoManager(this);
}

class TabelaDeMedidasDaoManager {
  final _$TabelaDeMedidasDaoMixin _db;
  TabelaDeMedidasDaoManager(this._db);
  $$TabelasDeMedidasTableTableManager get tabelasDeMedidas =>
      $$TabelasDeMedidasTableTableManager(
        _db.attachedDatabase,
        _db.tabelasDeMedidas,
      );
}

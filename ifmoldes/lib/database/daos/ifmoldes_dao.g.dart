// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ifmoldes_dao.dart';

// ignore_for_file: type=lint
mixin _$DataAccessorMixin on DatabaseAccessor<Database> {
  $TabelasDeMedidasTable get tabelasDeMedidas =>
      attachedDatabase.tabelasDeMedidas;
  $MoldesTable get moldes => attachedDatabase.moldes;
  $PartesTable get partes => attachedDatabase.partes;
  $PassosTable get passos => attachedDatabase.passos;
  DataAccessorManager get managers => DataAccessorManager(this);
}

class DataAccessorManager {
  final _$DataAccessorMixin _db;
  DataAccessorManager(this._db);
  $$TabelasDeMedidasTableTableManager get tabelasDeMedidas =>
      $$TabelasDeMedidasTableTableManager(
        _db.attachedDatabase,
        _db.tabelasDeMedidas,
      );
  $$MoldesTableTableManager get moldes =>
      $$MoldesTableTableManager(_db.attachedDatabase, _db.moldes);
  $$PartesTableTableManager get partes =>
      $$PartesTableTableManager(_db.attachedDatabase, _db.partes);
  $$PassosTableTableManager get passos =>
      $$PassosTableTableManager(_db.attachedDatabase, _db.passos);
}

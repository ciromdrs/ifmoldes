// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ifmoldes_dao.dart';

// ignore_for_file: type=lint
mixin _$IFMoldesDAOMixin on DatabaseAccessor<AppDatabase> {
  $TabelasDeMedidasTable get tabelasDeMedidas =>
      attachedDatabase.tabelasDeMedidas;
  $MoldesTable get moldes => attachedDatabase.moldes;
  $PartesTable get partes => attachedDatabase.partes;
  $PassosTable get passos => attachedDatabase.passos;
  IFMoldesDAOManager get managers => IFMoldesDAOManager(this);
}

class IFMoldesDAOManager {
  final _$IFMoldesDAOMixin _db;
  IFMoldesDAOManager(this._db);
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

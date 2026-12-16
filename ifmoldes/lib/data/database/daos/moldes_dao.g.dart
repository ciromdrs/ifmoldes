// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moldes_dao.dart';

// ignore_for_file: type=lint
mixin _$MoldesDAOMixin on DatabaseAccessor<AppDatabase> {
  $MoldesTable get moldes => attachedDatabase.moldes;
  $PartesTable get partes => attachedDatabase.partes;
  $PassosTable get passos => attachedDatabase.passos;
  MoldesDAOManager get managers => MoldesDAOManager(this);
}

class MoldesDAOManager {
  final _$MoldesDAOMixin _db;
  MoldesDAOManager(this._db);
  $$MoldesTableTableManager get moldes =>
      $$MoldesTableTableManager(_db.attachedDatabase, _db.moldes);
  $$PartesTableTableManager get partes =>
      $$PartesTableTableManager(_db.attachedDatabase, _db.partes);
  $$PassosTableTableManager get passos =>
      $$PassosTableTableManager(_db.attachedDatabase, _db.passos);
}

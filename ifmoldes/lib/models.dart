import 'package:ifmoldes/medidas.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'dart:convert';

/// Model para TabelaDeMedidas.
// class TabelaDeMedidasModel {
//   String nome;
//   final TabelaDeMedidas tabela;
//   final DateTime dataCriacao;
//   DateTime ultimaModificacao;

//   TabelaDeMedidasModel({
//     required this.nome,
//     required this.tabela,
//     required this.dataCriacao,
//     required this.ultimaModificacao,
//   });
// }

class MedidasConverter extends TypeConverter<Map<String, double>, String> {
  const MedidasConverter();

  @override
  Map<String, double> fromSql(String fromDb) {
    return json.decode(fromDb) as Map<String, double>;
  }

  @override
  String toSql(dynamic value) {
    return json.encode(value);
  }
}

class TabelasDeMedidas extends Table {
  IntColumn      get id                => integer().autoIncrement()();
  TextColumn     get nome              => text().withLength(max: 80)();
  DateTimeColumn get dataCriacao       => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get ultimaModificacao => dateTime()();
  TextColumn     get tabela            => text().map(const MedidasConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Moldes extends Table {
  IntColumn  get id            => integer().autoIncrement()();
  TextColumn get modelo        => text().withLength(max: 80)();
  TextColumn get modelista     => text().withLength(max: 80)();
  TextColumn get referencia    => text().withLength(max: 12)();
  TextColumn get imagem        => text()(); // Coluna para salvar URL de imagem
  TextColumn get medidasPadrao => text().map(const MedidasConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Partes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text().withLength(max: 80)();
  IntColumn get quantidadeCortes => integer()();
  TextColumn get imagem => text()(); // Coluna para salvar URL de imagem
  IntColumn get molde => integer().references(Moldes, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Passos extends Table {
  IntColumn  get id         => integer().autoIncrement()();
  TextColumn get descricao  => text()();
  IntColumn  get medida     => integer()();
  RealColumn get divisor    => real()();
  RealColumn get incremento => real()();
  IntColumn  get parte      => integer().references(Partes, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [TabelasDeMedidas, Moldes, Partes, Passos])
class Database extends _$Database {
  Database(super.e);

  @override
  int get schemaVersion => 1;
}
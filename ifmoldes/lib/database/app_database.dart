import 'package:ifmoldes/medidas.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:ifmoldes/database/daos/ifmoldes_dao.dart';
import 'package:ifmoldes/medidas.dart';
import 'package:ifmoldes/data/moldes.dart';
import 'dart:convert';

part 'app_database.g.dart';

/// Model para TabelaDeMedidas.
class TabelaDeMedidasModel {
  String nome;
  final TabelaDeMedidas tabela;
  final DateTime dataCriacao;
  DateTime ultimaModificacao;

  TabelaDeMedidasModel({
    required this.nome,
    required this.tabela,
    required this.dataCriacao,
    required this.ultimaModificacao,
  });
}

class MedidasConverter extends TypeConverter<TabelaDeMedidas, String> {
  const MedidasConverter();

  @override
  TabelaDeMedidas fromSql(String fromDb) {
    final decoded = json.decode(fromDb) as Map;
    final map = <String, double>{
      for (final entry in decoded.entries)
        entry.key.toString(): (entry.value as num).toDouble()
    };
    return TabelaDeMedidas(map);
  }

  @override
  String toSql(dynamic value) {
    return json.encode(value);
  }
}

class TabelasDeMedidas extends Table {
  IntColumn      get id                => integer()();
  TextColumn     get nome              => text().withLength(max: 80)();
  DateTimeColumn get dataCriacao       => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get ultimaModificacao => dateTime()();
  TextColumn     get tabela            => text().map(const MedidasConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Moldes extends Table {
  IntColumn  get id            => integer()();
  TextColumn get modelo        => text().withLength(max: 80)();
  TextColumn get modelista     => text().withLength(max: 80)();
  TextColumn get referencia    => text().withLength(max: 12)();
  TextColumn get imagem        => text()(); // Coluna para salvar URL de imagem
  TextColumn get medidasPadrao => text().map(const MedidasConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Partes extends Table {
  IntColumn get id => integer()();
  TextColumn get nome => text().withLength(max: 80)();
  IntColumn get quantidadeCortes => integer()();
  TextColumn get imagem => text()(); // Coluna para salvar URL de imagem
  IntColumn get molde => integer().references(Moldes, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Passos extends Table {
  IntColumn  get id         => integer()();
  TextColumn get descricao  => text()();
  TextColumn get medida     => text()();
  RealColumn get divisor    => real()();
  RealColumn get incremento => real()();
  IntColumn  get parte      => integer().references(Partes, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [TabelasDeMedidas, Moldes, Partes, Passos], daos: [DataAccessor])
class Database extends _$Database {
  Database(super.e);

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (OpeningDetails details) async {
        if (!details.wasCreated) {
          return;
        }

        for (final molde in moldesExemplo) {
          final moldeEntry = MoldesCompanion(
            modelo:        Value(molde.modelo),
            modelista:     Value(molde.modelista),
            referencia:    Value(molde.referencia),
            imagem:        Value(molde.imagem),
            medidasPadrao: Value(molde.tabelaPadrao),
          );

          int moldeId = await into(moldes).insert(moldeEntry);

          for (final parte in molde.partes) {
            final parteEntry = PartesCompanion(
              nome: Value(parte.nome),
              quantidadeCortes: Value(parte.quantidade),
              imagem: Value(parte.imagem),
              molde: Value(moldeId),
            );

            int parteId = await into(partes).insert(parteEntry);

            for (final passo in parte.passos) {
              final passoEntry = PassosCompanion(
                descricao: Value(passo.descricao),
                medida: Value(passo.medida ?? ''),
                divisor: Value(passo.divisor),
                incremento: Value(passo.incremento),
                parte: Value(parteId),
              );

              await into(passos).insert(passoEntry);
            }
          }
        }
      }
    );
  }

  @override
  int get schemaVersion => 1;
}
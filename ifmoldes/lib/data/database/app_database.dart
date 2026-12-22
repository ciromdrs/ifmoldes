import 'package:ifmoldes/medidas.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:ifmoldes/data/database/daos/moldes_dao.dart';
import 'package:ifmoldes/data/database/daos/medidas_dao.dart';
import 'package:ifmoldes/medidas.dart';
import 'package:ifmoldes/example/moldes.dart';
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

/// Classe para converter de TabelaDeMedidas para SQL (String) e vice-versa
class MedidasConverter extends TypeConverter<TabelaDeMedidas, String> {
  const MedidasConverter();

  /// De SQL para TabelaDeMedidas
  @override
  TabelaDeMedidas fromSql(String fromDb) {
    final decoded = json.decode(fromDb) as Map;
    final map = <String, double>{
      for (final entry in decoded.entries)
        entry.key.toString(): (entry.value as num).toDouble()
    };
    return TabelaDeMedidas(map);
  }

  /// De TabelaDeMedidas para String (para salvar no banco)
  @override
  String toSql(dynamic value) {
    return json.encode(value);
  }
}

/// Tabela para o banco de dados referente às tabelas de medidas (ex.: medidas padrão)
class TabelasDeMedidas extends Table {
  IntColumn      get id                => integer()();
  TextColumn     get nome              => text().withLength(max: 80)();
  DateTimeColumn get dataCriacao       => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get ultimaModificacao => dateTime()();
  TextColumn     get tabela            => text().map(const MedidasConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabela de moldes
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

/// Tabela para as partes dos moldes
class Partes extends Table {
  IntColumn get id => integer()();
  TextColumn get nome => text().withLength(max: 80)();
  IntColumn get quantidadeCortes => integer()();
  TextColumn get imagem => text()(); // Coluna para salvar URL de imagem
  IntColumn get molde => integer().references(Moldes, #id)(); // foreign key para moldes

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabela para os passos referentes às partes dos moldes
class Passos extends Table {
  IntColumn  get id         => integer()();
  TextColumn get descricao  => text()();
  TextColumn get medida     => text()();
  RealColumn get divisor    => real()();
  RealColumn get incremento => real()();
  IntColumn  get parte      => integer().references(Partes, #id)(); // foreign key para partes

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Classe para instanciação do banco de dados
@DriftDatabase(tables: [TabelasDeMedidas, Moldes, Partes, Passos], daos: [MoldesDAO, TabelaDeMedidasDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  // Comandos para migrações (criação, atualização, etc.)
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      // Executar antes de o banco ser aberto
      beforeOpen: (OpeningDetails details) async {
        // details.wasCreated indica se o banco "acabou" de ser criado
        // Encerra a execução caso o banco já tenha sido criado anteriormente
        if (!details.wasCreated) {
          return;
        }

        for (final molde in moldesExemplo) {
          /* Classes <model>Companion são classes geradas pelo Drift (build_runner) utilizadas para
          operações insert e update no banco de dados */
          final moldeEntry = MoldesCompanion(
            modelo:        Value(molde.modelo),
            modelista:     Value(molde.modelista),
            referencia:    Value(molde.referencia),
            imagem:        Value(molde.imagem),
            medidasPadrao: Value(molde.tabelaPadrao),
          );

          // moldeId armazena o id do molde que acaba de ser inserido no banco
          int moldeId = await into(moldes).insert(moldeEntry);

          for (final parte in molde.partes) {
            final parteEntry = PartesCompanion(
              nome: Value(parte.nome),
              quantidadeCortes: Value(parte.quantidade),
              imagem: Value(parte.imagem),
              molde: Value(moldeId),
            );

            // parteId armazena o id da parte que acaba de ser inserida no banco
            int parteId = await into(partes).insert(parteEntry);

            for (final passo in parte.passos) {
              final passoEntry = PassosCompanion(
                descricao: Value(passo.descricao),
                medida: Value(passo.medida ?? ''),
                divisor: Value(passo.divisor),
                incremento: Value(passo.incremento),
                parte: Value(parteId),
              );

              // Inserir o passo no banco de dados (não é necessário armazenar seu id em uma variável)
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
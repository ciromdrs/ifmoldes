// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TabelasDeMedidasTable extends TabelasDeMedidas
    with TableInfo<$TabelasDeMedidasTable, TabelasDeMedida> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelasDeMedidasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataCriacaoMeta = const VerificationMeta(
    'dataCriacao',
  );
  @override
  late final GeneratedColumn<DateTime> dataCriacao = GeneratedColumn<DateTime>(
    'data_criacao',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _ultimaModificacaoMeta = const VerificationMeta(
    'ultimaModificacao',
  );
  @override
  late final GeneratedColumn<DateTime> ultimaModificacao =
      GeneratedColumn<DateTime>(
        'ultima_modificacao',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  late final GeneratedColumnWithTypeConverter<TabelaDeMedidas, String> tabela =
      GeneratedColumn<String>(
        'tabela',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TabelaDeMedidas>($TabelasDeMedidasTable.$convertertabela);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    dataCriacao,
    ultimaModificacao,
    tabela,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tabelas_de_medidas';
  @override
  VerificationContext validateIntegrity(
    Insertable<TabelasDeMedida> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('data_criacao')) {
      context.handle(
        _dataCriacaoMeta,
        dataCriacao.isAcceptableOrUnknown(
          data['data_criacao']!,
          _dataCriacaoMeta,
        ),
      );
    }
    if (data.containsKey('ultima_modificacao')) {
      context.handle(
        _ultimaModificacaoMeta,
        ultimaModificacao.isAcceptableOrUnknown(
          data['ultima_modificacao']!,
          _ultimaModificacaoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ultimaModificacaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TabelasDeMedida map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TabelasDeMedida(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      dataCriacao: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_criacao'],
      )!,
      ultimaModificacao: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultima_modificacao'],
      )!,
      tabela: $TabelasDeMedidasTable.$convertertabela.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tabela'],
        )!,
      ),
    );
  }

  @override
  $TabelasDeMedidasTable createAlias(String alias) {
    return $TabelasDeMedidasTable(attachedDatabase, alias);
  }

  static TypeConverter<TabelaDeMedidas, String> $convertertabela =
      const MedidasConverter();
}

class TabelasDeMedida extends DataClass implements Insertable<TabelasDeMedida> {
  final int id;
  final String nome;
  final DateTime dataCriacao;
  final DateTime ultimaModificacao;
  final TabelaDeMedidas tabela;
  const TabelasDeMedida({
    required this.id,
    required this.nome,
    required this.dataCriacao,
    required this.ultimaModificacao,
    required this.tabela,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['data_criacao'] = Variable<DateTime>(dataCriacao);
    map['ultima_modificacao'] = Variable<DateTime>(ultimaModificacao);
    {
      map['tabela'] = Variable<String>(
        $TabelasDeMedidasTable.$convertertabela.toSql(tabela),
      );
    }
    return map;
  }

  TabelasDeMedidasCompanion toCompanion(bool nullToAbsent) {
    return TabelasDeMedidasCompanion(
      id: Value(id),
      nome: Value(nome),
      dataCriacao: Value(dataCriacao),
      ultimaModificacao: Value(ultimaModificacao),
      tabela: Value(tabela),
    );
  }

  factory TabelasDeMedida.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TabelasDeMedida(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      dataCriacao: serializer.fromJson<DateTime>(json['dataCriacao']),
      ultimaModificacao: serializer.fromJson<DateTime>(
        json['ultimaModificacao'],
      ),
      tabela: serializer.fromJson<TabelaDeMedidas>(json['tabela']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'dataCriacao': serializer.toJson<DateTime>(dataCriacao),
      'ultimaModificacao': serializer.toJson<DateTime>(ultimaModificacao),
      'tabela': serializer.toJson<TabelaDeMedidas>(tabela),
    };
  }

  TabelasDeMedida copyWith({
    int? id,
    String? nome,
    DateTime? dataCriacao,
    DateTime? ultimaModificacao,
    TabelaDeMedidas? tabela,
  }) => TabelasDeMedida(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    dataCriacao: dataCriacao ?? this.dataCriacao,
    ultimaModificacao: ultimaModificacao ?? this.ultimaModificacao,
    tabela: tabela ?? this.tabela,
  );
  TabelasDeMedida copyWithCompanion(TabelasDeMedidasCompanion data) {
    return TabelasDeMedida(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      dataCriacao: data.dataCriacao.present
          ? data.dataCriacao.value
          : this.dataCriacao,
      ultimaModificacao: data.ultimaModificacao.present
          ? data.ultimaModificacao.value
          : this.ultimaModificacao,
      tabela: data.tabela.present ? data.tabela.value : this.tabela,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TabelasDeMedida(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('dataCriacao: $dataCriacao, ')
          ..write('ultimaModificacao: $ultimaModificacao, ')
          ..write('tabela: $tabela')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, dataCriacao, ultimaModificacao, tabela);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TabelasDeMedida &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.dataCriacao == this.dataCriacao &&
          other.ultimaModificacao == this.ultimaModificacao &&
          other.tabela == this.tabela);
}

class TabelasDeMedidasCompanion extends UpdateCompanion<TabelasDeMedida> {
  final Value<int> id;
  final Value<String> nome;
  final Value<DateTime> dataCriacao;
  final Value<DateTime> ultimaModificacao;
  final Value<TabelaDeMedidas> tabela;
  const TabelasDeMedidasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.dataCriacao = const Value.absent(),
    this.ultimaModificacao = const Value.absent(),
    this.tabela = const Value.absent(),
  });
  TabelasDeMedidasCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.dataCriacao = const Value.absent(),
    required DateTime ultimaModificacao,
    required TabelaDeMedidas tabela,
  }) : nome = Value(nome),
       ultimaModificacao = Value(ultimaModificacao),
       tabela = Value(tabela);
  static Insertable<TabelasDeMedida> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<DateTime>? dataCriacao,
    Expression<DateTime>? ultimaModificacao,
    Expression<String>? tabela,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (dataCriacao != null) 'data_criacao': dataCriacao,
      if (ultimaModificacao != null) 'ultima_modificacao': ultimaModificacao,
      if (tabela != null) 'tabela': tabela,
    });
  }

  TabelasDeMedidasCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<DateTime>? dataCriacao,
    Value<DateTime>? ultimaModificacao,
    Value<TabelaDeMedidas>? tabela,
  }) {
    return TabelasDeMedidasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      dataCriacao: dataCriacao ?? this.dataCriacao,
      ultimaModificacao: ultimaModificacao ?? this.ultimaModificacao,
      tabela: tabela ?? this.tabela,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (dataCriacao.present) {
      map['data_criacao'] = Variable<DateTime>(dataCriacao.value);
    }
    if (ultimaModificacao.present) {
      map['ultima_modificacao'] = Variable<DateTime>(ultimaModificacao.value);
    }
    if (tabela.present) {
      map['tabela'] = Variable<String>(
        $TabelasDeMedidasTable.$convertertabela.toSql(tabela.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelasDeMedidasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('dataCriacao: $dataCriacao, ')
          ..write('ultimaModificacao: $ultimaModificacao, ')
          ..write('tabela: $tabela')
          ..write(')'))
        .toString();
  }
}

class $MoldesTable extends Moldes with TableInfo<$MoldesTable, Molde> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoldesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeloMeta = const VerificationMeta('modelo');
  @override
  late final GeneratedColumn<String> modelo = GeneratedColumn<String>(
    'modelo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelistaMeta = const VerificationMeta(
    'modelista',
  );
  @override
  late final GeneratedColumn<String> modelista = GeneratedColumn<String>(
    'modelista',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenciaMeta = const VerificationMeta(
    'referencia',
  );
  @override
  late final GeneratedColumn<String> referencia = GeneratedColumn<String>(
    'referencia',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 12),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagemMeta = const VerificationMeta('imagem');
  @override
  late final GeneratedColumn<String> imagem = GeneratedColumn<String>(
    'imagem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TabelaDeMedidas, String>
  medidasPadrao = GeneratedColumn<String>(
    'medidas_padrao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<TabelaDeMedidas>($MoldesTable.$convertermedidasPadrao);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modelo,
    modelista,
    referencia,
    imagem,
    medidasPadrao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'moldes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Molde> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('modelo')) {
      context.handle(
        _modeloMeta,
        modelo.isAcceptableOrUnknown(data['modelo']!, _modeloMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloMeta);
    }
    if (data.containsKey('modelista')) {
      context.handle(
        _modelistaMeta,
        modelista.isAcceptableOrUnknown(data['modelista']!, _modelistaMeta),
      );
    } else if (isInserting) {
      context.missing(_modelistaMeta);
    }
    if (data.containsKey('referencia')) {
      context.handle(
        _referenciaMeta,
        referencia.isAcceptableOrUnknown(data['referencia']!, _referenciaMeta),
      );
    } else if (isInserting) {
      context.missing(_referenciaMeta);
    }
    if (data.containsKey('imagem')) {
      context.handle(
        _imagemMeta,
        imagem.isAcceptableOrUnknown(data['imagem']!, _imagemMeta),
      );
    } else if (isInserting) {
      context.missing(_imagemMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Molde map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Molde(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modelo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo'],
      )!,
      modelista: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelista'],
      )!,
      referencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referencia'],
      )!,
      imagem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imagem'],
      )!,
      medidasPadrao: $MoldesTable.$convertermedidasPadrao.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}medidas_padrao'],
        )!,
      ),
    );
  }

  @override
  $MoldesTable createAlias(String alias) {
    return $MoldesTable(attachedDatabase, alias);
  }

  static TypeConverter<TabelaDeMedidas, String> $convertermedidasPadrao =
      const MedidasConverter();
}

class Molde extends DataClass implements Insertable<Molde> {
  final int id;
  final String modelo;
  final String modelista;
  final String referencia;
  final String imagem;
  final TabelaDeMedidas medidasPadrao;
  const Molde({
    required this.id,
    required this.modelo,
    required this.modelista,
    required this.referencia,
    required this.imagem,
    required this.medidasPadrao,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['modelo'] = Variable<String>(modelo);
    map['modelista'] = Variable<String>(modelista);
    map['referencia'] = Variable<String>(referencia);
    map['imagem'] = Variable<String>(imagem);
    {
      map['medidas_padrao'] = Variable<String>(
        $MoldesTable.$convertermedidasPadrao.toSql(medidasPadrao),
      );
    }
    return map;
  }

  MoldesCompanion toCompanion(bool nullToAbsent) {
    return MoldesCompanion(
      id: Value(id),
      modelo: Value(modelo),
      modelista: Value(modelista),
      referencia: Value(referencia),
      imagem: Value(imagem),
      medidasPadrao: Value(medidasPadrao),
    );
  }

  factory Molde.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Molde(
      id: serializer.fromJson<int>(json['id']),
      modelo: serializer.fromJson<String>(json['modelo']),
      modelista: serializer.fromJson<String>(json['modelista']),
      referencia: serializer.fromJson<String>(json['referencia']),
      imagem: serializer.fromJson<String>(json['imagem']),
      medidasPadrao: serializer.fromJson<TabelaDeMedidas>(
        json['medidasPadrao'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modelo': serializer.toJson<String>(modelo),
      'modelista': serializer.toJson<String>(modelista),
      'referencia': serializer.toJson<String>(referencia),
      'imagem': serializer.toJson<String>(imagem),
      'medidasPadrao': serializer.toJson<TabelaDeMedidas>(medidasPadrao),
    };
  }

  Molde copyWith({
    int? id,
    String? modelo,
    String? modelista,
    String? referencia,
    String? imagem,
    TabelaDeMedidas? medidasPadrao,
  }) => Molde(
    id: id ?? this.id,
    modelo: modelo ?? this.modelo,
    modelista: modelista ?? this.modelista,
    referencia: referencia ?? this.referencia,
    imagem: imagem ?? this.imagem,
    medidasPadrao: medidasPadrao ?? this.medidasPadrao,
  );
  Molde copyWithCompanion(MoldesCompanion data) {
    return Molde(
      id: data.id.present ? data.id.value : this.id,
      modelo: data.modelo.present ? data.modelo.value : this.modelo,
      modelista: data.modelista.present ? data.modelista.value : this.modelista,
      referencia: data.referencia.present
          ? data.referencia.value
          : this.referencia,
      imagem: data.imagem.present ? data.imagem.value : this.imagem,
      medidasPadrao: data.medidasPadrao.present
          ? data.medidasPadrao.value
          : this.medidasPadrao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Molde(')
          ..write('id: $id, ')
          ..write('modelo: $modelo, ')
          ..write('modelista: $modelista, ')
          ..write('referencia: $referencia, ')
          ..write('imagem: $imagem, ')
          ..write('medidasPadrao: $medidasPadrao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, modelo, modelista, referencia, imagem, medidasPadrao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Molde &&
          other.id == this.id &&
          other.modelo == this.modelo &&
          other.modelista == this.modelista &&
          other.referencia == this.referencia &&
          other.imagem == this.imagem &&
          other.medidasPadrao == this.medidasPadrao);
}

class MoldesCompanion extends UpdateCompanion<Molde> {
  final Value<int> id;
  final Value<String> modelo;
  final Value<String> modelista;
  final Value<String> referencia;
  final Value<String> imagem;
  final Value<TabelaDeMedidas> medidasPadrao;
  const MoldesCompanion({
    this.id = const Value.absent(),
    this.modelo = const Value.absent(),
    this.modelista = const Value.absent(),
    this.referencia = const Value.absent(),
    this.imagem = const Value.absent(),
    this.medidasPadrao = const Value.absent(),
  });
  MoldesCompanion.insert({
    this.id = const Value.absent(),
    required String modelo,
    required String modelista,
    required String referencia,
    required String imagem,
    required TabelaDeMedidas medidasPadrao,
  }) : modelo = Value(modelo),
       modelista = Value(modelista),
       referencia = Value(referencia),
       imagem = Value(imagem),
       medidasPadrao = Value(medidasPadrao);
  static Insertable<Molde> custom({
    Expression<int>? id,
    Expression<String>? modelo,
    Expression<String>? modelista,
    Expression<String>? referencia,
    Expression<String>? imagem,
    Expression<String>? medidasPadrao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modelo != null) 'modelo': modelo,
      if (modelista != null) 'modelista': modelista,
      if (referencia != null) 'referencia': referencia,
      if (imagem != null) 'imagem': imagem,
      if (medidasPadrao != null) 'medidas_padrao': medidasPadrao,
    });
  }

  MoldesCompanion copyWith({
    Value<int>? id,
    Value<String>? modelo,
    Value<String>? modelista,
    Value<String>? referencia,
    Value<String>? imagem,
    Value<TabelaDeMedidas>? medidasPadrao,
  }) {
    return MoldesCompanion(
      id: id ?? this.id,
      modelo: modelo ?? this.modelo,
      modelista: modelista ?? this.modelista,
      referencia: referencia ?? this.referencia,
      imagem: imagem ?? this.imagem,
      medidasPadrao: medidasPadrao ?? this.medidasPadrao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modelo.present) {
      map['modelo'] = Variable<String>(modelo.value);
    }
    if (modelista.present) {
      map['modelista'] = Variable<String>(modelista.value);
    }
    if (referencia.present) {
      map['referencia'] = Variable<String>(referencia.value);
    }
    if (imagem.present) {
      map['imagem'] = Variable<String>(imagem.value);
    }
    if (medidasPadrao.present) {
      map['medidas_padrao'] = Variable<String>(
        $MoldesTable.$convertermedidasPadrao.toSql(medidasPadrao.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoldesCompanion(')
          ..write('id: $id, ')
          ..write('modelo: $modelo, ')
          ..write('modelista: $modelista, ')
          ..write('referencia: $referencia, ')
          ..write('imagem: $imagem, ')
          ..write('medidasPadrao: $medidasPadrao')
          ..write(')'))
        .toString();
  }
}

class $PartesTable extends Partes with TableInfo<$PartesTable, Parte> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeCortesMeta = const VerificationMeta(
    'quantidadeCortes',
  );
  @override
  late final GeneratedColumn<int> quantidadeCortes = GeneratedColumn<int>(
    'quantidade_cortes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagemMeta = const VerificationMeta('imagem');
  @override
  late final GeneratedColumn<String> imagem = GeneratedColumn<String>(
    'imagem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moldeMeta = const VerificationMeta('molde');
  @override
  late final GeneratedColumn<int> molde = GeneratedColumn<int>(
    'molde',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES moldes (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    quantidadeCortes,
    imagem,
    molde,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'partes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Parte> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('quantidade_cortes')) {
      context.handle(
        _quantidadeCortesMeta,
        quantidadeCortes.isAcceptableOrUnknown(
          data['quantidade_cortes']!,
          _quantidadeCortesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantidadeCortesMeta);
    }
    if (data.containsKey('imagem')) {
      context.handle(
        _imagemMeta,
        imagem.isAcceptableOrUnknown(data['imagem']!, _imagemMeta),
      );
    } else if (isInserting) {
      context.missing(_imagemMeta);
    }
    if (data.containsKey('molde')) {
      context.handle(
        _moldeMeta,
        molde.isAcceptableOrUnknown(data['molde']!, _moldeMeta),
      );
    } else if (isInserting) {
      context.missing(_moldeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Parte map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Parte(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      quantidadeCortes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantidade_cortes'],
      )!,
      imagem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imagem'],
      )!,
      molde: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}molde'],
      )!,
    );
  }

  @override
  $PartesTable createAlias(String alias) {
    return $PartesTable(attachedDatabase, alias);
  }
}

class Parte extends DataClass implements Insertable<Parte> {
  final int id;
  final String nome;
  final int quantidadeCortes;
  final String imagem;
  final int molde;
  const Parte({
    required this.id,
    required this.nome,
    required this.quantidadeCortes,
    required this.imagem,
    required this.molde,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['quantidade_cortes'] = Variable<int>(quantidadeCortes);
    map['imagem'] = Variable<String>(imagem);
    map['molde'] = Variable<int>(molde);
    return map;
  }

  PartesCompanion toCompanion(bool nullToAbsent) {
    return PartesCompanion(
      id: Value(id),
      nome: Value(nome),
      quantidadeCortes: Value(quantidadeCortes),
      imagem: Value(imagem),
      molde: Value(molde),
    );
  }

  factory Parte.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Parte(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      quantidadeCortes: serializer.fromJson<int>(json['quantidadeCortes']),
      imagem: serializer.fromJson<String>(json['imagem']),
      molde: serializer.fromJson<int>(json['molde']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'quantidadeCortes': serializer.toJson<int>(quantidadeCortes),
      'imagem': serializer.toJson<String>(imagem),
      'molde': serializer.toJson<int>(molde),
    };
  }

  Parte copyWith({
    int? id,
    String? nome,
    int? quantidadeCortes,
    String? imagem,
    int? molde,
  }) => Parte(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    quantidadeCortes: quantidadeCortes ?? this.quantidadeCortes,
    imagem: imagem ?? this.imagem,
    molde: molde ?? this.molde,
  );
  Parte copyWithCompanion(PartesCompanion data) {
    return Parte(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      quantidadeCortes: data.quantidadeCortes.present
          ? data.quantidadeCortes.value
          : this.quantidadeCortes,
      imagem: data.imagem.present ? data.imagem.value : this.imagem,
      molde: data.molde.present ? data.molde.value : this.molde,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Parte(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('quantidadeCortes: $quantidadeCortes, ')
          ..write('imagem: $imagem, ')
          ..write('molde: $molde')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, quantidadeCortes, imagem, molde);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Parte &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.quantidadeCortes == this.quantidadeCortes &&
          other.imagem == this.imagem &&
          other.molde == this.molde);
}

class PartesCompanion extends UpdateCompanion<Parte> {
  final Value<int> id;
  final Value<String> nome;
  final Value<int> quantidadeCortes;
  final Value<String> imagem;
  final Value<int> molde;
  const PartesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.quantidadeCortes = const Value.absent(),
    this.imagem = const Value.absent(),
    this.molde = const Value.absent(),
  });
  PartesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required int quantidadeCortes,
    required String imagem,
    required int molde,
  }) : nome = Value(nome),
       quantidadeCortes = Value(quantidadeCortes),
       imagem = Value(imagem),
       molde = Value(molde);
  static Insertable<Parte> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<int>? quantidadeCortes,
    Expression<String>? imagem,
    Expression<int>? molde,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (quantidadeCortes != null) 'quantidade_cortes': quantidadeCortes,
      if (imagem != null) 'imagem': imagem,
      if (molde != null) 'molde': molde,
    });
  }

  PartesCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<int>? quantidadeCortes,
    Value<String>? imagem,
    Value<int>? molde,
  }) {
    return PartesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      quantidadeCortes: quantidadeCortes ?? this.quantidadeCortes,
      imagem: imagem ?? this.imagem,
      molde: molde ?? this.molde,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (quantidadeCortes.present) {
      map['quantidade_cortes'] = Variable<int>(quantidadeCortes.value);
    }
    if (imagem.present) {
      map['imagem'] = Variable<String>(imagem.value);
    }
    if (molde.present) {
      map['molde'] = Variable<int>(molde.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('quantidadeCortes: $quantidadeCortes, ')
          ..write('imagem: $imagem, ')
          ..write('molde: $molde')
          ..write(')'))
        .toString();
  }
}

class $PassosTable extends Passos with TableInfo<$PassosTable, Passo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PassosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medidaMeta = const VerificationMeta('medida');
  @override
  late final GeneratedColumn<String> medida = GeneratedColumn<String>(
    'medida',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _divisorMeta = const VerificationMeta(
    'divisor',
  );
  @override
  late final GeneratedColumn<double> divisor = GeneratedColumn<double>(
    'divisor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incrementoMeta = const VerificationMeta(
    'incremento',
  );
  @override
  late final GeneratedColumn<double> incremento = GeneratedColumn<double>(
    'incremento',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parteMeta = const VerificationMeta('parte');
  @override
  late final GeneratedColumn<int> parte = GeneratedColumn<int>(
    'parte',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES partes (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    descricao,
    medida,
    divisor,
    incremento,
    parte,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'passos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Passo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('medida')) {
      context.handle(
        _medidaMeta,
        medida.isAcceptableOrUnknown(data['medida']!, _medidaMeta),
      );
    } else if (isInserting) {
      context.missing(_medidaMeta);
    }
    if (data.containsKey('divisor')) {
      context.handle(
        _divisorMeta,
        divisor.isAcceptableOrUnknown(data['divisor']!, _divisorMeta),
      );
    } else if (isInserting) {
      context.missing(_divisorMeta);
    }
    if (data.containsKey('incremento')) {
      context.handle(
        _incrementoMeta,
        incremento.isAcceptableOrUnknown(data['incremento']!, _incrementoMeta),
      );
    } else if (isInserting) {
      context.missing(_incrementoMeta);
    }
    if (data.containsKey('parte')) {
      context.handle(
        _parteMeta,
        parte.isAcceptableOrUnknown(data['parte']!, _parteMeta),
      );
    } else if (isInserting) {
      context.missing(_parteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Passo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Passo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      medida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medida'],
      )!,
      divisor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}divisor'],
      )!,
      incremento: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}incremento'],
      )!,
      parte: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parte'],
      )!,
    );
  }

  @override
  $PassosTable createAlias(String alias) {
    return $PassosTable(attachedDatabase, alias);
  }
}

class Passo extends DataClass implements Insertable<Passo> {
  final int id;
  final String descricao;
  final String medida;
  final double divisor;
  final double incremento;
  final int parte;
  const Passo({
    required this.id,
    required this.descricao,
    required this.medida,
    required this.divisor,
    required this.incremento,
    required this.parte,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    map['medida'] = Variable<String>(medida);
    map['divisor'] = Variable<double>(divisor);
    map['incremento'] = Variable<double>(incremento);
    map['parte'] = Variable<int>(parte);
    return map;
  }

  PassosCompanion toCompanion(bool nullToAbsent) {
    return PassosCompanion(
      id: Value(id),
      descricao: Value(descricao),
      medida: Value(medida),
      divisor: Value(divisor),
      incremento: Value(incremento),
      parte: Value(parte),
    );
  }

  factory Passo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Passo(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
      medida: serializer.fromJson<String>(json['medida']),
      divisor: serializer.fromJson<double>(json['divisor']),
      incremento: serializer.fromJson<double>(json['incremento']),
      parte: serializer.fromJson<int>(json['parte']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
      'medida': serializer.toJson<String>(medida),
      'divisor': serializer.toJson<double>(divisor),
      'incremento': serializer.toJson<double>(incremento),
      'parte': serializer.toJson<int>(parte),
    };
  }

  Passo copyWith({
    int? id,
    String? descricao,
    String? medida,
    double? divisor,
    double? incremento,
    int? parte,
  }) => Passo(
    id: id ?? this.id,
    descricao: descricao ?? this.descricao,
    medida: medida ?? this.medida,
    divisor: divisor ?? this.divisor,
    incremento: incremento ?? this.incremento,
    parte: parte ?? this.parte,
  );
  Passo copyWithCompanion(PassosCompanion data) {
    return Passo(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      medida: data.medida.present ? data.medida.value : this.medida,
      divisor: data.divisor.present ? data.divisor.value : this.divisor,
      incremento: data.incremento.present
          ? data.incremento.value
          : this.incremento,
      parte: data.parte.present ? data.parte.value : this.parte,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Passo(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('medida: $medida, ')
          ..write('divisor: $divisor, ')
          ..write('incremento: $incremento, ')
          ..write('parte: $parte')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, descricao, medida, divisor, incremento, parte);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Passo &&
          other.id == this.id &&
          other.descricao == this.descricao &&
          other.medida == this.medida &&
          other.divisor == this.divisor &&
          other.incremento == this.incremento &&
          other.parte == this.parte);
}

class PassosCompanion extends UpdateCompanion<Passo> {
  final Value<int> id;
  final Value<String> descricao;
  final Value<String> medida;
  final Value<double> divisor;
  final Value<double> incremento;
  final Value<int> parte;
  const PassosCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.medida = const Value.absent(),
    this.divisor = const Value.absent(),
    this.incremento = const Value.absent(),
    this.parte = const Value.absent(),
  });
  PassosCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    required String medida,
    required double divisor,
    required double incremento,
    required int parte,
  }) : descricao = Value(descricao),
       medida = Value(medida),
       divisor = Value(divisor),
       incremento = Value(incremento),
       parte = Value(parte);
  static Insertable<Passo> custom({
    Expression<int>? id,
    Expression<String>? descricao,
    Expression<String>? medida,
    Expression<double>? divisor,
    Expression<double>? incremento,
    Expression<int>? parte,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (medida != null) 'medida': medida,
      if (divisor != null) 'divisor': divisor,
      if (incremento != null) 'incremento': incremento,
      if (parte != null) 'parte': parte,
    });
  }

  PassosCompanion copyWith({
    Value<int>? id,
    Value<String>? descricao,
    Value<String>? medida,
    Value<double>? divisor,
    Value<double>? incremento,
    Value<int>? parte,
  }) {
    return PassosCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      medida: medida ?? this.medida,
      divisor: divisor ?? this.divisor,
      incremento: incremento ?? this.incremento,
      parte: parte ?? this.parte,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (medida.present) {
      map['medida'] = Variable<String>(medida.value);
    }
    if (divisor.present) {
      map['divisor'] = Variable<double>(divisor.value);
    }
    if (incremento.present) {
      map['incremento'] = Variable<double>(incremento.value);
    }
    if (parte.present) {
      map['parte'] = Variable<int>(parte.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PassosCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('medida: $medida, ')
          ..write('divisor: $divisor, ')
          ..write('incremento: $incremento, ')
          ..write('parte: $parte')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  _$AppDatabase.connect(DatabaseConnection c) : super.connect(c);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TabelasDeMedidasTable tabelasDeMedidas = $TabelasDeMedidasTable(
    this,
  );
  late final $MoldesTable moldes = $MoldesTable(this);
  late final $PartesTable partes = $PartesTable(this);
  late final $PassosTable passos = $PassosTable(this);
  late final MoldesDAO moldesDAO = MoldesDAO(this as AppDatabase);
  late final TabelaDeMedidasDao tabelaDeMedidasDao = TabelaDeMedidasDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tabelasDeMedidas,
    moldes,
    partes,
    passos,
  ];
}

typedef $$TabelasDeMedidasTableCreateCompanionBuilder =
    TabelasDeMedidasCompanion Function({
      Value<int> id,
      required String nome,
      Value<DateTime> dataCriacao,
      required DateTime ultimaModificacao,
      required TabelaDeMedidas tabela,
    });
typedef $$TabelasDeMedidasTableUpdateCompanionBuilder =
    TabelasDeMedidasCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<DateTime> dataCriacao,
      Value<DateTime> ultimaModificacao,
      Value<TabelaDeMedidas> tabela,
    });

class $$TabelasDeMedidasTableFilterComposer
    extends Composer<_$AppDatabase, $TabelasDeMedidasTable> {
  $$TabelasDeMedidasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataCriacao => $composableBuilder(
    column: $table.dataCriacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimaModificacao => $composableBuilder(
    column: $table.ultimaModificacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TabelaDeMedidas, TabelaDeMedidas, String>
  get tabela => $composableBuilder(
    column: $table.tabela,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$TabelasDeMedidasTableOrderingComposer
    extends Composer<_$AppDatabase, $TabelasDeMedidasTable> {
  $$TabelasDeMedidasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataCriacao => $composableBuilder(
    column: $table.dataCriacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimaModificacao => $composableBuilder(
    column: $table.ultimaModificacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabela => $composableBuilder(
    column: $table.tabela,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelasDeMedidasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TabelasDeMedidasTable> {
  $$TabelasDeMedidasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<DateTime> get dataCriacao => $composableBuilder(
    column: $table.dataCriacao,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ultimaModificacao => $composableBuilder(
    column: $table.ultimaModificacao,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<TabelaDeMedidas, String> get tabela =>
      $composableBuilder(column: $table.tabela, builder: (column) => column);
}

class $$TabelasDeMedidasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TabelasDeMedidasTable,
          TabelasDeMedida,
          $$TabelasDeMedidasTableFilterComposer,
          $$TabelasDeMedidasTableOrderingComposer,
          $$TabelasDeMedidasTableAnnotationComposer,
          $$TabelasDeMedidasTableCreateCompanionBuilder,
          $$TabelasDeMedidasTableUpdateCompanionBuilder,
          (
            TabelasDeMedida,
            BaseReferences<
              _$AppDatabase,
              $TabelasDeMedidasTable,
              TabelasDeMedida
            >,
          ),
          TabelasDeMedida,
          PrefetchHooks Function()
        > {
  $$TabelasDeMedidasTableTableManager(
    _$AppDatabase db,
    $TabelasDeMedidasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelasDeMedidasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelasDeMedidasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelasDeMedidasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<DateTime> dataCriacao = const Value.absent(),
                Value<DateTime> ultimaModificacao = const Value.absent(),
                Value<TabelaDeMedidas> tabela = const Value.absent(),
              }) => TabelasDeMedidasCompanion(
                id: id,
                nome: nome,
                dataCriacao: dataCriacao,
                ultimaModificacao: ultimaModificacao,
                tabela: tabela,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<DateTime> dataCriacao = const Value.absent(),
                required DateTime ultimaModificacao,
                required TabelaDeMedidas tabela,
              }) => TabelasDeMedidasCompanion.insert(
                id: id,
                nome: nome,
                dataCriacao: dataCriacao,
                ultimaModificacao: ultimaModificacao,
                tabela: tabela,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TabelasDeMedidasTable, TabelasDeMedida>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TabelasDeMedidasTable,
                    TabelasDeMedida
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelasDeMedidasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TabelasDeMedidasTable,
      TabelasDeMedida,
      $$TabelasDeMedidasTableFilterComposer,
      $$TabelasDeMedidasTableOrderingComposer,
      $$TabelasDeMedidasTableAnnotationComposer,
      $$TabelasDeMedidasTableCreateCompanionBuilder,
      $$TabelasDeMedidasTableUpdateCompanionBuilder,
      (
        TabelasDeMedida,
        BaseReferences<_$AppDatabase, $TabelasDeMedidasTable, TabelasDeMedida>,
      ),
      TabelasDeMedida,
      PrefetchHooks Function()
    >;
typedef $$MoldesTableCreateCompanionBuilder = MoldesCompanion Function({
  Value<int> id,
  required String modelo,
  required String modelista,
  required String referencia,
  required String imagem,
  required TabelaDeMedidas medidasPadrao,
});
typedef $$MoldesTableUpdateCompanionBuilder = MoldesCompanion Function({
  Value<int> id,
  Value<String> modelo,
  Value<String> modelista,
  Value<String> referencia,
  Value<String> imagem,
  Value<TabelaDeMedidas> medidasPadrao,
});

final class $$MoldesTableReferences
    extends BaseReferences<_$AppDatabase, $MoldesTable, Molde> {
  $$MoldesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PartesTable, List<Parte>> _partesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.partes,
    aliasName: 'moldes__id__partes__molde',
  );

  $$PartesTableProcessedTableManager get partesRefs {
    final manager = $$PartesTableTableManager(
      $_db,
      $_db.partes,
    ).filter((f) => f.molde.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_partesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MoldesTableFilterComposer
    extends Composer<_$AppDatabase, $MoldesTable> {
  $$MoldesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelista => $composableBuilder(
    column: $table.modelista,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagem => $composableBuilder(
    column: $table.imagem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TabelaDeMedidas, TabelaDeMedidas, String>
  get medidasPadrao => $composableBuilder(
    column: $table.medidasPadrao,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> partesRefs(
    Expression<bool> Function($$PartesTableFilterComposer f) f,
  ) {
    final $$PartesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partes,
      getReferencedColumn: (t) => t.molde,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartesTableFilterComposer(
            $db: $db,
            $table: $db.partes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MoldesTableOrderingComposer
    extends Composer<_$AppDatabase, $MoldesTable> {
  $$MoldesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelista => $composableBuilder(
    column: $table.modelista,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagem => $composableBuilder(
    column: $table.imagem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medidasPadrao => $composableBuilder(
    column: $table.medidasPadrao,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoldesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoldesTable> {
  $$MoldesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelo =>
      $composableBuilder(column: $table.modelo, builder: (column) => column);

  GeneratedColumn<String> get modelista =>
      $composableBuilder(column: $table.modelista, builder: (column) => column);

  GeneratedColumn<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagem =>
      $composableBuilder(column: $table.imagem, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TabelaDeMedidas, String> get medidasPadrao =>
      $composableBuilder(
        column: $table.medidasPadrao,
        builder: (column) => column,
      );

  Expression<T> partesRefs<T extends Object>(
    Expression<T> Function($$PartesTableAnnotationComposer a) f,
  ) {
    final $$PartesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partes,
      getReferencedColumn: (t) => t.molde,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartesTableAnnotationComposer(
            $db: $db,
            $table: $db.partes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MoldesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoldesTable,
          Molde,
          $$MoldesTableFilterComposer,
          $$MoldesTableOrderingComposer,
          $$MoldesTableAnnotationComposer,
          $$MoldesTableCreateCompanionBuilder,
          $$MoldesTableUpdateCompanionBuilder,
          (Molde, $$MoldesTableReferences),
          Molde,
          PrefetchHooks Function({bool partesRefs})
        > {
  $$MoldesTableTableManager(_$AppDatabase db, $MoldesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoldesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoldesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoldesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modelo = const Value.absent(),
                Value<String> modelista = const Value.absent(),
                Value<String> referencia = const Value.absent(),
                Value<String> imagem = const Value.absent(),
                Value<TabelaDeMedidas> medidasPadrao = const Value.absent(),
              }) => MoldesCompanion(
                id: id,
                modelo: modelo,
                modelista: modelista,
                referencia: referencia,
                imagem: imagem,
                medidasPadrao: medidasPadrao,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modelo,
                required String modelista,
                required String referencia,
                required String imagem,
                required TabelaDeMedidas medidasPadrao,
              }) => MoldesCompanion.insert(
                id: id,
                modelo: modelo,
                modelista: modelista,
                referencia: referencia,
                imagem: imagem,
                medidasPadrao: medidasPadrao,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoldesTable, Molde>(table),
                  $$MoldesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({partesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (partesRefs) db.partes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (partesRefs)
                    await $_getPrefetchedDataByColumns<
                      Molde,
                      $MoldesTable,
                      Parte,
                      $PartesTable
                    >(
                      currentTable: table,
                      referencedTable: $$MoldesTableReferences._partesRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$MoldesTableReferences(db, table, p0).partesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'molde',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MoldesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoldesTable,
      Molde,
      $$MoldesTableFilterComposer,
      $$MoldesTableOrderingComposer,
      $$MoldesTableAnnotationComposer,
      $$MoldesTableCreateCompanionBuilder,
      $$MoldesTableUpdateCompanionBuilder,
      (Molde, $$MoldesTableReferences),
      Molde,
      PrefetchHooks Function({bool partesRefs})
    >;
typedef $$PartesTableCreateCompanionBuilder = PartesCompanion Function({
  Value<int> id,
  required String nome,
  required int quantidadeCortes,
  required String imagem,
  required int molde,
});
typedef $$PartesTableUpdateCompanionBuilder = PartesCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<int> quantidadeCortes,
  Value<String> imagem,
  Value<int> molde,
});

final class $$PartesTableReferences
    extends BaseReferences<_$AppDatabase, $PartesTable, Parte> {
  $$PartesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MoldesTable _moldeTable(_$AppDatabase db) =>
      db.moldes.createAlias('partes__molde__moldes__id');

  $$MoldesTableProcessedTableManager get molde {
    final $_column = $_itemColumn<int>('molde')!;

    final manager = $$MoldesTableTableManager(
      $_db,
      $_db.moldes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_moldeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PassosTable, List<Passo>> _passosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.passos,
    aliasName: 'partes__id__passos__parte',
  );

  $$PassosTableProcessedTableManager get passosRefs {
    final manager = $$PassosTableTableManager(
      $_db,
      $_db.passos,
    ).filter((f) => f.parte.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_passosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PartesTableFilterComposer
    extends Composer<_$AppDatabase, $PartesTable> {
  $$PartesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantidadeCortes => $composableBuilder(
    column: $table.quantidadeCortes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagem => $composableBuilder(
    column: $table.imagem,
    builder: (column) => ColumnFilters(column),
  );

  $$MoldesTableFilterComposer get molde {
    final $$MoldesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.molde,
      referencedTable: $db.moldes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoldesTableFilterComposer(
            $db: $db,
            $table: $db.moldes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> passosRefs(
    Expression<bool> Function($$PassosTableFilterComposer f) f,
  ) {
    final $$PassosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.passos,
      getReferencedColumn: (t) => t.parte,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PassosTableFilterComposer(
            $db: $db,
            $table: $db.passos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PartesTableOrderingComposer
    extends Composer<_$AppDatabase, $PartesTable> {
  $$PartesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantidadeCortes => $composableBuilder(
    column: $table.quantidadeCortes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagem => $composableBuilder(
    column: $table.imagem,
    builder: (column) => ColumnOrderings(column),
  );

  $$MoldesTableOrderingComposer get molde {
    final $$MoldesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.molde,
      referencedTable: $db.moldes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoldesTableOrderingComposer(
            $db: $db,
            $table: $db.moldes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartesTable> {
  $$PartesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<int> get quantidadeCortes => $composableBuilder(
    column: $table.quantidadeCortes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagem =>
      $composableBuilder(column: $table.imagem, builder: (column) => column);

  $$MoldesTableAnnotationComposer get molde {
    final $$MoldesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.molde,
      referencedTable: $db.moldes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoldesTableAnnotationComposer(
            $db: $db,
            $table: $db.moldes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> passosRefs<T extends Object>(
    Expression<T> Function($$PassosTableAnnotationComposer a) f,
  ) {
    final $$PassosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.passos,
      getReferencedColumn: (t) => t.parte,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PassosTableAnnotationComposer(
            $db: $db,
            $table: $db.passos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PartesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartesTable,
          Parte,
          $$PartesTableFilterComposer,
          $$PartesTableOrderingComposer,
          $$PartesTableAnnotationComposer,
          $$PartesTableCreateCompanionBuilder,
          $$PartesTableUpdateCompanionBuilder,
          (Parte, $$PartesTableReferences),
          Parte,
          PrefetchHooks Function({bool molde, bool passosRefs})
        > {
  $$PartesTableTableManager(_$AppDatabase db, $PartesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<int> quantidadeCortes = const Value.absent(),
                Value<String> imagem = const Value.absent(),
                Value<int> molde = const Value.absent(),
              }) => PartesCompanion(
                id: id,
                nome: nome,
                quantidadeCortes: quantidadeCortes,
                imagem: imagem,
                molde: molde,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required int quantidadeCortes,
                required String imagem,
                required int molde,
              }) => PartesCompanion.insert(
                id: id,
                nome: nome,
                quantidadeCortes: quantidadeCortes,
                imagem: imagem,
                molde: molde,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PartesTable, Parte>(table),
                  $$PartesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({molde = false, passosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (passosRefs) db.passos],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (molde) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.molde,
                        referencedTable: $$PartesTableReferences._moldeTable(
                          db,
                        ),
                        referencedColumn: $$PartesTableReferences
                            ._moldeTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (passosRefs)
                    await $_getPrefetchedDataByColumns<
                      Parte,
                      $PartesTable,
                      Passo,
                      $PassosTable
                    >(
                      currentTable: table,
                      referencedTable: $$PartesTableReferences._passosRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$PartesTableReferences(db, table, p0).passosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'parte',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PartesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartesTable,
      Parte,
      $$PartesTableFilterComposer,
      $$PartesTableOrderingComposer,
      $$PartesTableAnnotationComposer,
      $$PartesTableCreateCompanionBuilder,
      $$PartesTableUpdateCompanionBuilder,
      (Parte, $$PartesTableReferences),
      Parte,
      PrefetchHooks Function({bool molde, bool passosRefs})
    >;
typedef $$PassosTableCreateCompanionBuilder = PassosCompanion Function({
  Value<int> id,
  required String descricao,
  required String medida,
  required double divisor,
  required double incremento,
  required int parte,
});
typedef $$PassosTableUpdateCompanionBuilder = PassosCompanion Function({
  Value<int> id,
  Value<String> descricao,
  Value<String> medida,
  Value<double> divisor,
  Value<double> incremento,
  Value<int> parte,
});

final class $$PassosTableReferences
    extends BaseReferences<_$AppDatabase, $PassosTable, Passo> {
  $$PassosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PartesTable _parteTable(_$AppDatabase db) =>
      db.partes.createAlias('passos__parte__partes__id');

  $$PartesTableProcessedTableManager get parte {
    final $_column = $_itemColumn<int>('parte')!;

    final manager = $$PartesTableTableManager(
      $_db,
      $_db.partes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parteTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PassosTableFilterComposer
    extends Composer<_$AppDatabase, $PassosTable> {
  $$PassosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medida => $composableBuilder(
    column: $table.medida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get divisor => $composableBuilder(
    column: $table.divisor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incremento => $composableBuilder(
    column: $table.incremento,
    builder: (column) => ColumnFilters(column),
  );

  $$PartesTableFilterComposer get parte {
    final $$PartesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parte,
      referencedTable: $db.partes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartesTableFilterComposer(
            $db: $db,
            $table: $db.partes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PassosTableOrderingComposer
    extends Composer<_$AppDatabase, $PassosTable> {
  $$PassosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medida => $composableBuilder(
    column: $table.medida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get divisor => $composableBuilder(
    column: $table.divisor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incremento => $composableBuilder(
    column: $table.incremento,
    builder: (column) => ColumnOrderings(column),
  );

  $$PartesTableOrderingComposer get parte {
    final $$PartesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parte,
      referencedTable: $db.partes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartesTableOrderingComposer(
            $db: $db,
            $table: $db.partes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PassosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PassosTable> {
  $$PassosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get medida =>
      $composableBuilder(column: $table.medida, builder: (column) => column);

  GeneratedColumn<double> get divisor =>
      $composableBuilder(column: $table.divisor, builder: (column) => column);

  GeneratedColumn<double> get incremento => $composableBuilder(
    column: $table.incremento,
    builder: (column) => column,
  );

  $$PartesTableAnnotationComposer get parte {
    final $$PartesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parte,
      referencedTable: $db.partes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartesTableAnnotationComposer(
            $db: $db,
            $table: $db.partes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PassosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PassosTable,
          Passo,
          $$PassosTableFilterComposer,
          $$PassosTableOrderingComposer,
          $$PassosTableAnnotationComposer,
          $$PassosTableCreateCompanionBuilder,
          $$PassosTableUpdateCompanionBuilder,
          (Passo, $$PassosTableReferences),
          Passo,
          PrefetchHooks Function({bool parte})
        > {
  $$PassosTableTableManager(_$AppDatabase db, $PassosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PassosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PassosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PassosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String> medida = const Value.absent(),
                Value<double> divisor = const Value.absent(),
                Value<double> incremento = const Value.absent(),
                Value<int> parte = const Value.absent(),
              }) => PassosCompanion(
                id: id,
                descricao: descricao,
                medida: medida,
                divisor: divisor,
                incremento: incremento,
                parte: parte,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String descricao,
                required String medida,
                required double divisor,
                required double incremento,
                required int parte,
              }) => PassosCompanion.insert(
                id: id,
                descricao: descricao,
                medida: medida,
                divisor: divisor,
                incremento: incremento,
                parte: parte,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PassosTable, Passo>(table),
                  $$PassosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({parte = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (parte) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.parte,
                        referencedTable: $$PassosTableReferences._parteTable(
                          db,
                        ),
                        referencedColumn: $$PassosTableReferences
                            ._parteTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PassosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PassosTable,
      Passo,
      $$PassosTableFilterComposer,
      $$PassosTableOrderingComposer,
      $$PassosTableAnnotationComposer,
      $$PassosTableCreateCompanionBuilder,
      $$PassosTableUpdateCompanionBuilder,
      (Passo, $$PassosTableReferences),
      Passo,
      PrefetchHooks Function({bool parte})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TabelasDeMedidasTableTableManager get tabelasDeMedidas =>
      $$TabelasDeMedidasTableTableManager(_db, _db.tabelasDeMedidas);
  $$MoldesTableTableManager get moldes =>
      $$MoldesTableTableManager(_db, _db.moldes);
  $$PartesTableTableManager get partes =>
      $$PartesTableTableManager(_db, _db.partes);
  $$PassosTableTableManager get passos =>
      $$PassosTableTableManager(_db, _db.passos);
}

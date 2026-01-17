// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AudiosTable extends Audios with TableInfo<$AudiosTable, Audio> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AudiosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _audioUrlMeta =
      const VerificationMeta('audioUrl');
  @override
  late final GeneratedColumn<String> audioUrl = GeneratedColumn<String>(
      'audio_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _originalSentencesJsonMeta =
      const VerificationMeta('originalSentencesJson');
  @override
  late final GeneratedColumn<String> originalSentencesJson =
      GeneratedColumn<String>('original_sentences_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, audioUrl, title, originalSentencesJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audios';
  @override
  VerificationContext validateIntegrity(Insertable<Audio> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('audio_url')) {
      context.handle(_audioUrlMeta,
          audioUrl.isAcceptableOrUnknown(data['audio_url']!, _audioUrlMeta));
    } else if (isInserting) {
      context.missing(_audioUrlMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('original_sentences_json')) {
      context.handle(
          _originalSentencesJsonMeta,
          originalSentencesJson.isAcceptableOrUnknown(
              data['original_sentences_json']!, _originalSentencesJsonMeta));
    } else if (isInserting) {
      context.missing(_originalSentencesJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Audio map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Audio(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      audioUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_url'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      originalSentencesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}original_sentences_json'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AudiosTable createAlias(String alias) {
    return $AudiosTable(attachedDatabase, alias);
  }
}

class Audio extends DataClass implements Insertable<Audio> {
  final String id;
  final String audioUrl;
  final String title;
  final String originalSentencesJson;
  final DateTime createdAt;
  const Audio(
      {required this.id,
      required this.audioUrl,
      required this.title,
      required this.originalSentencesJson,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['audio_url'] = Variable<String>(audioUrl);
    map['title'] = Variable<String>(title);
    map['original_sentences_json'] = Variable<String>(originalSentencesJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AudiosCompanion toCompanion(bool nullToAbsent) {
    return AudiosCompanion(
      id: Value(id),
      audioUrl: Value(audioUrl),
      title: Value(title),
      originalSentencesJson: Value(originalSentencesJson),
      createdAt: Value(createdAt),
    );
  }

  factory Audio.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Audio(
      id: serializer.fromJson<String>(json['id']),
      audioUrl: serializer.fromJson<String>(json['audioUrl']),
      title: serializer.fromJson<String>(json['title']),
      originalSentencesJson:
          serializer.fromJson<String>(json['originalSentencesJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'audioUrl': serializer.toJson<String>(audioUrl),
      'title': serializer.toJson<String>(title),
      'originalSentencesJson': serializer.toJson<String>(originalSentencesJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Audio copyWith(
          {String? id,
          String? audioUrl,
          String? title,
          String? originalSentencesJson,
          DateTime? createdAt}) =>
      Audio(
        id: id ?? this.id,
        audioUrl: audioUrl ?? this.audioUrl,
        title: title ?? this.title,
        originalSentencesJson:
            originalSentencesJson ?? this.originalSentencesJson,
        createdAt: createdAt ?? this.createdAt,
      );
  Audio copyWithCompanion(AudiosCompanion data) {
    return Audio(
      id: data.id.present ? data.id.value : this.id,
      audioUrl: data.audioUrl.present ? data.audioUrl.value : this.audioUrl,
      title: data.title.present ? data.title.value : this.title,
      originalSentencesJson: data.originalSentencesJson.present
          ? data.originalSentencesJson.value
          : this.originalSentencesJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Audio(')
          ..write('id: $id, ')
          ..write('audioUrl: $audioUrl, ')
          ..write('title: $title, ')
          ..write('originalSentencesJson: $originalSentencesJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, audioUrl, title, originalSentencesJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Audio &&
          other.id == this.id &&
          other.audioUrl == this.audioUrl &&
          other.title == this.title &&
          other.originalSentencesJson == this.originalSentencesJson &&
          other.createdAt == this.createdAt);
}

class AudiosCompanion extends UpdateCompanion<Audio> {
  final Value<String> id;
  final Value<String> audioUrl;
  final Value<String> title;
  final Value<String> originalSentencesJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AudiosCompanion({
    this.id = const Value.absent(),
    this.audioUrl = const Value.absent(),
    this.title = const Value.absent(),
    this.originalSentencesJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AudiosCompanion.insert({
    required String id,
    required String audioUrl,
    required String title,
    required String originalSentencesJson,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        audioUrl = Value(audioUrl),
        title = Value(title),
        originalSentencesJson = Value(originalSentencesJson),
        createdAt = Value(createdAt);
  static Insertable<Audio> custom({
    Expression<String>? id,
    Expression<String>? audioUrl,
    Expression<String>? title,
    Expression<String>? originalSentencesJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (audioUrl != null) 'audio_url': audioUrl,
      if (title != null) 'title': title,
      if (originalSentencesJson != null)
        'original_sentences_json': originalSentencesJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AudiosCompanion copyWith(
      {Value<String>? id,
      Value<String>? audioUrl,
      Value<String>? title,
      Value<String>? originalSentencesJson,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return AudiosCompanion(
      id: id ?? this.id,
      audioUrl: audioUrl ?? this.audioUrl,
      title: title ?? this.title,
      originalSentencesJson:
          originalSentencesJson ?? this.originalSentencesJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (audioUrl.present) {
      map['audio_url'] = Variable<String>(audioUrl.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (originalSentencesJson.present) {
      map['original_sentences_json'] =
          Variable<String>(originalSentencesJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AudiosCompanion(')
          ..write('id: $id, ')
          ..write('audioUrl: $audioUrl, ')
          ..write('title: $title, ')
          ..write('originalSentencesJson: $originalSentencesJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SentencesTable extends Sentences
    with TableInfo<$SentencesTable, Sentence> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SentencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _audioIdMeta =
      const VerificationMeta('audioId');
  @override
  late final GeneratedColumn<String> audioId = GeneratedColumn<String>(
      'audio_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sentenceTextMeta =
      const VerificationMeta('sentenceText');
  @override
  late final GeneratedColumn<String> sentenceText = GeneratedColumn<String>(
      'sentence_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<double> start = GeneratedColumn<double>(
      'start', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<double> end = GeneratedColumn<double>(
      'end', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _hiddenMeta = const VerificationMeta('hidden');
  @override
  late final GeneratedColumn<bool> hidden = GeneratedColumn<bool>(
      'hidden', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("hidden" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _playCountMeta =
      const VerificationMeta('playCount');
  @override
  late final GeneratedColumn<int> playCount = GeneratedColumn<int>(
      'play_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, audioId, sentenceText, start, end, hidden, playCount, orderIndex];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sentences';
  @override
  VerificationContext validateIntegrity(Insertable<Sentence> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('audio_id')) {
      context.handle(_audioIdMeta,
          audioId.isAcceptableOrUnknown(data['audio_id']!, _audioIdMeta));
    } else if (isInserting) {
      context.missing(_audioIdMeta);
    }
    if (data.containsKey('sentence_text')) {
      context.handle(
          _sentenceTextMeta,
          sentenceText.isAcceptableOrUnknown(
              data['sentence_text']!, _sentenceTextMeta));
    } else if (isInserting) {
      context.missing(_sentenceTextMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
          _startMeta, start.isAcceptableOrUnknown(data['start']!, _startMeta));
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
          _endMeta, end.isAcceptableOrUnknown(data['end']!, _endMeta));
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('hidden')) {
      context.handle(_hiddenMeta,
          hidden.isAcceptableOrUnknown(data['hidden']!, _hiddenMeta));
    }
    if (data.containsKey('play_count')) {
      context.handle(_playCountMeta,
          playCount.isAcceptableOrUnknown(data['play_count']!, _playCountMeta));
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sentence map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sentence(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      audioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_id'])!,
      sentenceText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sentence_text'])!,
      start: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start'])!,
      end: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end'])!,
      hidden: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}hidden'])!,
      playCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}play_count'])!,
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
    );
  }

  @override
  $SentencesTable createAlias(String alias) {
    return $SentencesTable(attachedDatabase, alias);
  }
}

class Sentence extends DataClass implements Insertable<Sentence> {
  final String id;
  final String audioId;
  final String sentenceText;
  final double start;
  final double end;
  final bool hidden;
  final int playCount;
  final int orderIndex;
  const Sentence(
      {required this.id,
      required this.audioId,
      required this.sentenceText,
      required this.start,
      required this.end,
      required this.hidden,
      required this.playCount,
      required this.orderIndex});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['audio_id'] = Variable<String>(audioId);
    map['sentence_text'] = Variable<String>(sentenceText);
    map['start'] = Variable<double>(start);
    map['end'] = Variable<double>(end);
    map['hidden'] = Variable<bool>(hidden);
    map['play_count'] = Variable<int>(playCount);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  SentencesCompanion toCompanion(bool nullToAbsent) {
    return SentencesCompanion(
      id: Value(id),
      audioId: Value(audioId),
      sentenceText: Value(sentenceText),
      start: Value(start),
      end: Value(end),
      hidden: Value(hidden),
      playCount: Value(playCount),
      orderIndex: Value(orderIndex),
    );
  }

  factory Sentence.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sentence(
      id: serializer.fromJson<String>(json['id']),
      audioId: serializer.fromJson<String>(json['audioId']),
      sentenceText: serializer.fromJson<String>(json['sentenceText']),
      start: serializer.fromJson<double>(json['start']),
      end: serializer.fromJson<double>(json['end']),
      hidden: serializer.fromJson<bool>(json['hidden']),
      playCount: serializer.fromJson<int>(json['playCount']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'audioId': serializer.toJson<String>(audioId),
      'sentenceText': serializer.toJson<String>(sentenceText),
      'start': serializer.toJson<double>(start),
      'end': serializer.toJson<double>(end),
      'hidden': serializer.toJson<bool>(hidden),
      'playCount': serializer.toJson<int>(playCount),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Sentence copyWith(
          {String? id,
          String? audioId,
          String? sentenceText,
          double? start,
          double? end,
          bool? hidden,
          int? playCount,
          int? orderIndex}) =>
      Sentence(
        id: id ?? this.id,
        audioId: audioId ?? this.audioId,
        sentenceText: sentenceText ?? this.sentenceText,
        start: start ?? this.start,
        end: end ?? this.end,
        hidden: hidden ?? this.hidden,
        playCount: playCount ?? this.playCount,
        orderIndex: orderIndex ?? this.orderIndex,
      );
  Sentence copyWithCompanion(SentencesCompanion data) {
    return Sentence(
      id: data.id.present ? data.id.value : this.id,
      audioId: data.audioId.present ? data.audioId.value : this.audioId,
      sentenceText: data.sentenceText.present
          ? data.sentenceText.value
          : this.sentenceText,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      hidden: data.hidden.present ? data.hidden.value : this.hidden,
      playCount: data.playCount.present ? data.playCount.value : this.playCount,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sentence(')
          ..write('id: $id, ')
          ..write('audioId: $audioId, ')
          ..write('sentenceText: $sentenceText, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('hidden: $hidden, ')
          ..write('playCount: $playCount, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, audioId, sentenceText, start, end, hidden, playCount, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sentence &&
          other.id == this.id &&
          other.audioId == this.audioId &&
          other.sentenceText == this.sentenceText &&
          other.start == this.start &&
          other.end == this.end &&
          other.hidden == this.hidden &&
          other.playCount == this.playCount &&
          other.orderIndex == this.orderIndex);
}

class SentencesCompanion extends UpdateCompanion<Sentence> {
  final Value<String> id;
  final Value<String> audioId;
  final Value<String> sentenceText;
  final Value<double> start;
  final Value<double> end;
  final Value<bool> hidden;
  final Value<int> playCount;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const SentencesCompanion({
    this.id = const Value.absent(),
    this.audioId = const Value.absent(),
    this.sentenceText = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.hidden = const Value.absent(),
    this.playCount = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SentencesCompanion.insert({
    required String id,
    required String audioId,
    required String sentenceText,
    required double start,
    required double end,
    this.hidden = const Value.absent(),
    this.playCount = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        audioId = Value(audioId),
        sentenceText = Value(sentenceText),
        start = Value(start),
        end = Value(end),
        orderIndex = Value(orderIndex);
  static Insertable<Sentence> custom({
    Expression<String>? id,
    Expression<String>? audioId,
    Expression<String>? sentenceText,
    Expression<double>? start,
    Expression<double>? end,
    Expression<bool>? hidden,
    Expression<int>? playCount,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (audioId != null) 'audio_id': audioId,
      if (sentenceText != null) 'sentence_text': sentenceText,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (hidden != null) 'hidden': hidden,
      if (playCount != null) 'play_count': playCount,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SentencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? audioId,
      Value<String>? sentenceText,
      Value<double>? start,
      Value<double>? end,
      Value<bool>? hidden,
      Value<int>? playCount,
      Value<int>? orderIndex,
      Value<int>? rowid}) {
    return SentencesCompanion(
      id: id ?? this.id,
      audioId: audioId ?? this.audioId,
      sentenceText: sentenceText ?? this.sentenceText,
      start: start ?? this.start,
      end: end ?? this.end,
      hidden: hidden ?? this.hidden,
      playCount: playCount ?? this.playCount,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (audioId.present) {
      map['audio_id'] = Variable<String>(audioId.value);
    }
    if (sentenceText.present) {
      map['sentence_text'] = Variable<String>(sentenceText.value);
    }
    if (start.present) {
      map['start'] = Variable<double>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<double>(end.value);
    }
    if (hidden.present) {
      map['hidden'] = Variable<bool>(hidden.value);
    }
    if (playCount.present) {
      map['play_count'] = Variable<int>(playCount.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SentencesCompanion(')
          ..write('id: $id, ')
          ..write('audioId: $audioId, ')
          ..write('sentenceText: $sentenceText, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('hidden: $hidden, ')
          ..write('playCount: $playCount, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AudiosTable audios = $AudiosTable(this);
  late final $SentencesTable sentences = $SentencesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [audios, sentences];
}

typedef $$AudiosTableCreateCompanionBuilder = AudiosCompanion Function({
  required String id,
  required String audioUrl,
  required String title,
  required String originalSentencesJson,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AudiosTableUpdateCompanionBuilder = AudiosCompanion Function({
  Value<String> id,
  Value<String> audioUrl,
  Value<String> title,
  Value<String> originalSentencesJson,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$AudiosTableFilterComposer
    extends Composer<_$AppDatabase, $AudiosTable> {
  $$AudiosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioUrl => $composableBuilder(
      column: $table.audioUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originalSentencesJson => $composableBuilder(
      column: $table.originalSentencesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$AudiosTableOrderingComposer
    extends Composer<_$AppDatabase, $AudiosTable> {
  $$AudiosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioUrl => $composableBuilder(
      column: $table.audioUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originalSentencesJson => $composableBuilder(
      column: $table.originalSentencesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$AudiosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AudiosTable> {
  $$AudiosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get audioUrl =>
      $composableBuilder(column: $table.audioUrl, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get originalSentencesJson => $composableBuilder(
      column: $table.originalSentencesJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AudiosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AudiosTable,
    Audio,
    $$AudiosTableFilterComposer,
    $$AudiosTableOrderingComposer,
    $$AudiosTableAnnotationComposer,
    $$AudiosTableCreateCompanionBuilder,
    $$AudiosTableUpdateCompanionBuilder,
    (Audio, BaseReferences<_$AppDatabase, $AudiosTable, Audio>),
    Audio,
    PrefetchHooks Function()> {
  $$AudiosTableTableManager(_$AppDatabase db, $AudiosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AudiosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AudiosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AudiosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> audioUrl = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> originalSentencesJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AudiosCompanion(
            id: id,
            audioUrl: audioUrl,
            title: title,
            originalSentencesJson: originalSentencesJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String audioUrl,
            required String title,
            required String originalSentencesJson,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AudiosCompanion.insert(
            id: id,
            audioUrl: audioUrl,
            title: title,
            originalSentencesJson: originalSentencesJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AudiosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AudiosTable,
    Audio,
    $$AudiosTableFilterComposer,
    $$AudiosTableOrderingComposer,
    $$AudiosTableAnnotationComposer,
    $$AudiosTableCreateCompanionBuilder,
    $$AudiosTableUpdateCompanionBuilder,
    (Audio, BaseReferences<_$AppDatabase, $AudiosTable, Audio>),
    Audio,
    PrefetchHooks Function()>;
typedef $$SentencesTableCreateCompanionBuilder = SentencesCompanion Function({
  required String id,
  required String audioId,
  required String sentenceText,
  required double start,
  required double end,
  Value<bool> hidden,
  Value<int> playCount,
  required int orderIndex,
  Value<int> rowid,
});
typedef $$SentencesTableUpdateCompanionBuilder = SentencesCompanion Function({
  Value<String> id,
  Value<String> audioId,
  Value<String> sentenceText,
  Value<double> start,
  Value<double> end,
  Value<bool> hidden,
  Value<int> playCount,
  Value<int> orderIndex,
  Value<int> rowid,
});

class $$SentencesTableFilterComposer
    extends Composer<_$AppDatabase, $SentencesTable> {
  $$SentencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioId => $composableBuilder(
      column: $table.audioId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sentenceText => $composableBuilder(
      column: $table.sentenceText, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hidden => $composableBuilder(
      column: $table.hidden, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get playCount => $composableBuilder(
      column: $table.playCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));
}

class $$SentencesTableOrderingComposer
    extends Composer<_$AppDatabase, $SentencesTable> {
  $$SentencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioId => $composableBuilder(
      column: $table.audioId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sentenceText => $composableBuilder(
      column: $table.sentenceText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hidden => $composableBuilder(
      column: $table.hidden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get playCount => $composableBuilder(
      column: $table.playCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));
}

class $$SentencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SentencesTable> {
  $$SentencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get audioId =>
      $composableBuilder(column: $table.audioId, builder: (column) => column);

  GeneratedColumn<String> get sentenceText => $composableBuilder(
      column: $table.sentenceText, builder: (column) => column);

  GeneratedColumn<double> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<double> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<bool> get hidden =>
      $composableBuilder(column: $table.hidden, builder: (column) => column);

  GeneratedColumn<int> get playCount =>
      $composableBuilder(column: $table.playCount, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);
}

class $$SentencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SentencesTable,
    Sentence,
    $$SentencesTableFilterComposer,
    $$SentencesTableOrderingComposer,
    $$SentencesTableAnnotationComposer,
    $$SentencesTableCreateCompanionBuilder,
    $$SentencesTableUpdateCompanionBuilder,
    (Sentence, BaseReferences<_$AppDatabase, $SentencesTable, Sentence>),
    Sentence,
    PrefetchHooks Function()> {
  $$SentencesTableTableManager(_$AppDatabase db, $SentencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SentencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SentencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SentencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> audioId = const Value.absent(),
            Value<String> sentenceText = const Value.absent(),
            Value<double> start = const Value.absent(),
            Value<double> end = const Value.absent(),
            Value<bool> hidden = const Value.absent(),
            Value<int> playCount = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SentencesCompanion(
            id: id,
            audioId: audioId,
            sentenceText: sentenceText,
            start: start,
            end: end,
            hidden: hidden,
            playCount: playCount,
            orderIndex: orderIndex,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String audioId,
            required String sentenceText,
            required double start,
            required double end,
            Value<bool> hidden = const Value.absent(),
            Value<int> playCount = const Value.absent(),
            required int orderIndex,
            Value<int> rowid = const Value.absent(),
          }) =>
              SentencesCompanion.insert(
            id: id,
            audioId: audioId,
            sentenceText: sentenceText,
            start: start,
            end: end,
            hidden: hidden,
            playCount: playCount,
            orderIndex: orderIndex,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SentencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SentencesTable,
    Sentence,
    $$SentencesTableFilterComposer,
    $$SentencesTableOrderingComposer,
    $$SentencesTableAnnotationComposer,
    $$SentencesTableCreateCompanionBuilder,
    $$SentencesTableUpdateCompanionBuilder,
    (Sentence, BaseReferences<_$AppDatabase, $SentencesTable, Sentence>),
    Sentence,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AudiosTableTableManager get audios =>
      $$AudiosTableTableManager(_db, _db.audios);
  $$SentencesTableTableManager get sentences =>
      $$SentencesTableTableManager(_db, _db.sentences);
}

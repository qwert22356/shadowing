import 'dart:io';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

part 'database.g.dart';

// Audios 表
class Audios extends Table {
  TextColumn get id => text()();
  TextColumn get audioUrl => text()();
  TextColumn get title => text()();
  TextColumn get originalSentencesJson => text()(); // 存储原始句子数据的 JSON
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Sentences 表
class Sentences extends Table {
  TextColumn get id => text()();
  TextColumn get audioId => text()();
  TextColumn get sentenceText => text()();
  RealColumn get start => real()();
  RealColumn get end => real()();
  BoolColumn get hidden => boolean().withDefault(const Constant(false))();
  IntColumn get playCount => integer().withDefault(const Constant(0))();
  IntColumn get orderIndex => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Audios, Sentences])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from == 1) {
        // 添加 originalSentencesJson 字段
        await migrator.addColumn(audios, audios.originalSentencesJson);
      }
    },
  );

  // Audio 操作
  Future<Audio> insertAudio(Audio audio) {
    return into(audios).insertReturningOrNull(audio).then((value) => value!);
  }

  Future<List<Audio>> getAllAudios() {
    return (select(audios)..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<Audio?> getAudioById(String id) {
    return (select(audios)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> deleteAudio(String id) async {
    await (delete(sentences)..where((t) => t.audioId.equals(id))).go();
    await (delete(audios)..where((t) => t.id.equals(id))).go();
  }

  // 恢复音频到初始状态
  Future<bool> restoreAudioToOriginal(String audioId) async {
    try {
      final audio = await getAudioById(audioId);
      if (audio == null || audio.originalSentencesJson.isEmpty) {
        return false;
      }

      // 解析原始句子数据
      final jsonData = json.decode(audio.originalSentencesJson) as List;
      
      // 删除现有句子
      await (delete(sentences)..where((t) => t.audioId.equals(audioId))).go();
      
      // 重新插入原始句子
      final originalSentences = jsonData.asMap().entries.map((entry) {
        final data = entry.value as Map<String, dynamic>;
        return SentencesCompanion.insert(
          id: const Uuid().v4(),
          audioId: audioId,
          sentenceText: data['text'] as String,
          start: (data['start'] as num).toDouble(),
          end: (data['end'] as num).toDouble(),
          orderIndex: entry.key,
        );
      }).toList();
      
      await insertSentences(originalSentences);
      return true;
    } catch (e) {
      debugPrint('Error restoring audio: $e');
      return false;
    }
  }

  // Sentence 操作
  Future<void> insertSentences(List<SentencesCompanion> sentenceList) {
    return batch((batch) {
      batch.insertAll(sentences, sentenceList);
    });
  }

  Future<List<Sentence>> getSentencesByAudioId(String audioId) {
    return (select(sentences)
          ..where((t) => t.audioId.equals(audioId))
          ..orderBy([(t) => OrderingTerm.asc(t.orderIndex)]))
        .get();
  }

  Future<void> updateSentence(Sentence sentence) {
    return update(sentences).replace(sentence);
  }

  Future<void> deleteSentence(String id) {
    return (delete(sentences)..where((t) => t.id.equals(id))).go();
  }

  // 增加播放计数
  Future<void> incrementSentencePlayCount(String sentenceId) async {
    final sentence = await (select(sentences)
          ..where((t) => t.id.equals(sentenceId)))
        .getSingleOrNull();
    if (sentence != null) {
      await update(sentences).replace(
        sentence.copyWith(playCount: sentence.playCount + 1),
      );
    }
  }

  // 批量更新 orderIndex
  Future<void> updateSentencesOrder(List<Sentence> sentenceList) {
    return batch((batch) {
      for (var i = 0; i < sentenceList.length; i++) {
        batch.update(
          sentences,
          sentenceList[i].copyWith(orderIndex: i),
          where: (t) => t.id.equals(sentenceList[i].id),
        );
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'shadowing_trainer.db'));
    return NativeDatabase(file);
  });
}


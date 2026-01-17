import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:shadowing_trainer/data/database.dart';
import 'package:uuid/uuid.dart';

class SentenceEditSheet extends StatelessWidget {
  final Sentence sentence;
  final List<Sentence> sentences;
  final AppDatabase database;
  final VoidCallback onSentencesChanged;

  const SentenceEditSheet({
    super.key,
    required this.sentence,
    required this.sentences,
    required this.database,
    required this.onSentencesChanged,
  });

  @override
  Widget build(BuildContext context) {
    final index = sentences.indexWhere((s) => s.id == sentence.id);
    final canMergePrevious = index > 0;
    final canMergeNext = index < sentences.length - 1;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 句子预览
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                sentence.sentenceText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const Divider(),
            
            // Hide/Show
            ListTile(
              leading: Icon(sentence.hidden ? Icons.visibility : Icons.visibility_off),
              title: Text(sentence.hidden ? 'Show' : 'Hide'),
              onTap: () {
                _toggleHidden(context);
              },
            ),
            
            // Merge with previous
            ListTile(
              leading: const Icon(Icons.merge_type),
              title: const Text('Merge with previous'),
              enabled: canMergePrevious,
              onTap: canMergePrevious
                  ? () => _mergeWithPrevious(context, index)
                  : null,
            ),
            
            // Merge with next
            ListTile(
              leading: const Icon(Icons.merge_type),
              title: const Text('Merge with next'),
              enabled: canMergeNext,
              onTap: canMergeNext
                  ? () => _mergeWithNext(context, index)
                  : null,
            ),
            
            // Split sentence
            ListTile(
              leading: const Icon(Icons.call_split),
              title: const Text('Split sentence'),
              onTap: () => _showSplitDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleHidden(BuildContext context) async {
    final updated = sentence.copyWith(hidden: !sentence.hidden);
    await database.updateSentence(updated);
    if (context.mounted) {
      Navigator.pop(context);
    }
    onSentencesChanged();
  }

  Future<void> _mergeWithPrevious(BuildContext context, int index) async {
    try {
      final previous = sentences[index - 1];
      
      // 创建合并后的句子
      final merged = previous.copyWith(
        sentenceText: '${previous.sentenceText} ${sentence.sentenceText}',
        end: sentence.end,
      );

      // 删除当前句子
      await database.deleteSentence(sentence.id);
      
      // 更新合并后的句子
      await database.updateSentence(merged);
      
      // 重新排序所有句子
      await _reorderSentences();
      
      if (context.mounted) {
        Navigator.pop(context);
      }
      
      // 确保在关闭 sheet 后再刷新
      await Future.delayed(const Duration(milliseconds: 150));
      onSentencesChanged();
    } catch (e) {
      debugPrint('Error merging with previous: $e');
    }
  }

  Future<void> _mergeWithNext(BuildContext context, int index) async {
    try {
      final next = sentences[index + 1];
      
      // 创建合并后的句子
      final merged = sentence.copyWith(
        sentenceText: '${sentence.sentenceText} ${next.sentenceText}',
        end: next.end,
      );

      // 删除下一句
      await database.deleteSentence(next.id);
      
      // 更新合并后的句子
      await database.updateSentence(merged);
      
      // 重新排序所有句子
      await _reorderSentences();
      
      if (context.mounted) {
        Navigator.pop(context);
      }
      
      // 确保在关闭 sheet 后再刷新
      await Future.delayed(const Duration(milliseconds: 150));
      onSentencesChanged();
    } catch (e) {
      debugPrint('Error merging with next: $e');
    }
  }

  Future<void> _reorderSentences() async {
    // 重新获取所有句子并更新 orderIndex
    final allSentences = await database.getSentencesByAudioId(sentence.audioId);
    final reordered = <Sentence>[];
    for (var i = 0; i < allSentences.length; i++) {
      reordered.add(allSentences[i].copyWith(orderIndex: i));
    }
    await database.updateSentencesOrder(reordered);
  }

  Future<void> _showSplitDialog(BuildContext context) async {
    final controller = TextEditingController(text: sentence.sentenceText);
    
    final result = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Split Sentence'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('将光标放在想要拆分的位置：'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLines: 3,
              autofocus: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '点击文本设置拆分位置',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              final cursorPosition = controller.selection.baseOffset;
              if (cursorPosition > 0 && cursorPosition < controller.text.length) {
                Navigator.pop(dialogContext, cursorPosition);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('请将光标放在文本中间')),
                );
              }
            },
            child: const Text('拆分'),
          ),
        ],
      ),
    );
    
    if (result != null && context.mounted) {
      await _splitSentence(context, result);
    }
  }

  Future<void> _splitSentence(BuildContext context, int position) async {
    try {
      debugPrint('=== Split Sentence Start ===');
      debugPrint('Original text: "${sentence.sentenceText}"');
      debugPrint('Split position: $position');
      debugPrint('Original time: ${sentence.start} - ${sentence.end}');
      
      final text1 = sentence.sentenceText.substring(0, position).trim();
      final text2 = sentence.sentenceText.substring(position).trim();
      
      debugPrint('Text1: "$text1"');
      debugPrint('Text2: "$text2"');
      
      if (text1.isEmpty || text2.isEmpty) {
        debugPrint('Error: One part is empty');
        return;
      }

      // 计算时间分配（按字符比例）
      final totalLength = text1.length + text2.length;
      final ratio = text1.length / totalLength;
      final duration = sentence.end - sentence.start;
      final midPoint = sentence.start + (duration * ratio);

      debugPrint('Time split: ${sentence.start} -> $midPoint -> ${sentence.end}');

      final index = sentences.indexWhere((s) => s.id == sentence.id);
      final newId = const Uuid().v4();

      // 创建第一句（更新现有句子）
      final sentence1 = sentence.copyWith(
        sentenceText: text1,
        end: midPoint,
        orderIndex: index,
      );

      // 创建第二句（新句子）
      final sentence2Companion = SentencesCompanion.insert(
        id: newId,
        audioId: sentence.audioId,
        sentenceText: text2,
        start: midPoint,
        end: sentence.end,
        orderIndex: index + 1,
        hidden: Value(sentence.hidden),
        playCount: const Value(0),
      );

      debugPrint('Updating sentence 1: ${sentence1.sentenceText}');
      // 更新第一句
      await database.updateSentence(sentence1);
      
      debugPrint('Inserting sentence 2: $text2');
      // 插入第二句
      await database.into(database.sentences).insert(sentence2Companion);
      
      debugPrint('Reordering sentences...');
      // 重新排序所有句子
      await _reorderSentences();
      
      debugPrint('Verifying split result...');
      final allSentences = await database.getSentencesByAudioId(sentence.audioId);
      debugPrint('Total sentences after split: ${allSentences.length}');
      for (var s in allSentences) {
        debugPrint('  - [${s.orderIndex}] ${s.sentenceText.substring(0, s.sentenceText.length > 30 ? 30 : s.sentenceText.length)}...');
      }
      
      if (context.mounted) {
        Navigator.pop(context); // 关闭 bottom sheet
      }
      
      // 确保在关闭后再刷新
      await Future.delayed(const Duration(milliseconds: 200));
      onSentencesChanged();
      
      debugPrint('=== Split Sentence Complete ===');
    } catch (e, stackTrace) {
      debugPrint('Error splitting sentence: $e');
      debugPrint('Stack trace: $stackTrace');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('拆分失败: $e')),
        );
      }
    }
  }
}


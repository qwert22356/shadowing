import 'package:flutter/material.dart';
import 'package:shadowing_trainer/controllers/player_controller.dart';
import 'package:shadowing_trainer/data/database.dart';
import 'package:shadowing_trainer/widgets/sentence_edit_sheet.dart';

class SentenceList extends StatefulWidget {
  final String audioId;
  final AppDatabase database;
  final PlayerController playerController;

  const SentenceList({
    super.key,
    required this.audioId,
    required this.database,
    required this.playerController,
  });

  @override
  State<SentenceList> createState() => _SentenceListState();
}

class _SentenceListState extends State<SentenceList> {
  List<Sentence> _sentences = [];

  @override
  void initState() {
    super.initState();
    _loadSentences();
  }

  Future<void> _loadSentences() async {
    final sentences = await widget.database.getSentencesByAudioId(widget.audioId);
    if (mounted) {
      setState(() {
        _sentences = sentences;
      });
      // 更新播放器的句子列表
      widget.playerController.updateSentences(sentences);
    }
  }

  void _onSentenceTap(Sentence sentence) {
    widget.playerController.playSentence(sentence);
  }

  void _onSentenceLongPress(Sentence sentence) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => SentenceEditSheet(
        sentence: sentence,
        sentences: _sentences,
        database: widget.database,
        onSentencesChanged: _loadSentences,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_sentences.isEmpty) {
      return const Center(
        child: Text('没有句子数据'),
      );
    }

    return ListenableBuilder(
      listenable: widget.playerController,
      builder: (context, _) {
        final currentSentence = widget.playerController.state.currentSentence;
        
        return ListView.builder(
          itemCount: _sentences.length,
          itemBuilder: (context, index) {
            final sentence = _sentences[index];
            final isPlaying = currentSentence?.id == sentence.id;

            return ListTile(
              leading: CircleAvatar(
                backgroundColor: isPlaying
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey[300],
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: isPlaying ? Colors.white : Colors.black87,
                    fontWeight: isPlaying ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
              title: Text(
                sentence.hidden ? '••••••••' : sentence.sentenceText,
                style: TextStyle(
                  fontWeight: isPlaying ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              subtitle: Text(
                '${sentence.start.toStringAsFixed(1)}s - ${sentence.end.toStringAsFixed(1)}s',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              trailing: sentence.playCount > 0
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${sentence.playCount}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : null,
              onTap: () => _onSentenceTap(sentence),
              onLongPress: () => _onSentenceLongPress(sentence),
            );
          },
        );
      },
    );
  }
}


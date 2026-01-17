import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shadowing_trainer/controllers/player_controller.dart';
import 'package:shadowing_trainer/data/database.dart';
import 'package:shadowing_trainer/services/api_service.dart';
import 'package:shadowing_trainer/widgets/sentence_list.dart';
import 'package:uuid/uuid.dart';

class HomeTab extends StatefulWidget {
  final AppDatabase database;
  final PlayerController playerController;

  const HomeTab({
    super.key,
    required this.database,
    required this.playerController,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<Audio> _audios = [];
  Audio? _selectedAudio;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAudios();
  }

  Future<void> _loadAudios() async {
    final audios = await widget.database.getAllAudios();
    setState(() {
      _audios = audios;
    });
  }

  Future<void> _showAddAudioDialog() async {
    final controller = TextEditingController();
    
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('导入音频'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: '音频 URL',
            hintText: 'https://example.com/audio.mp3',
          ),
          keyboardType: TextInputType.url,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('导入'),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty) {
      await _importAudio(result);
    }
  }

  Future<void> _importAudio(String audioUrl) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // 调用 API 获取转录结果
      final apiService = ApiService();
      final transcription = await apiService.transcribeUrl(audioUrl);

      // 创建 Audio 记录
      final audioId = const Uuid().v4();
      
      // 保存原始句子数据为 JSON
      final originalJson = jsonEncode(
        transcription.sentences.map((s) => {
          'text': s.text,
          'start': s.start,
          'end': s.end,
        }).toList(),
      );
      
      final audio = Audio(
        id: audioId,
        audioUrl: audioUrl,
        title: _extractTitleFromUrl(audioUrl),
        originalSentencesJson: originalJson,
        createdAt: DateTime.now(),
      );

      await widget.database.insertAudio(audio);

      // 创建 Sentence 记录
      final sentences = transcription.sentences.asMap().entries.map((entry) {
        return SentencesCompanion.insert(
          id: const Uuid().v4(),
          audioId: audioId,
          sentenceText: entry.value.text,
          start: entry.value.start,
          end: entry.value.end,
          orderIndex: entry.key,
        );
      }).toList();

      await widget.database.insertSentences(sentences);

      // 重新加载列表
      await _loadAudios();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('音频导入成功')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导入失败: $e')),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _extractTitleFromUrl(String url) {
    final uri = Uri.parse(url);
    final segments = uri.pathSegments;
    if (segments.isNotEmpty) {
      return segments.last.replaceAll(RegExp(r'\.[^.]+$'), '');
    }
    return 'Unknown Audio';
  }

  Future<void> _selectAudio(Audio audio) async {
    try {
      final sentences = await widget.database.getSentencesByAudioId(audio.id);
      
      if (sentences.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('该音频没有句子数据')),
          );
        }
        return;
      }
      
      await widget.playerController.loadAudio(audio, sentences);
      
      if (mounted) {
        setState(() {
          _selectedAudio = audio;
        });
      }
    } catch (e) {
      debugPrint('Error selecting audio: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('加载音频失败: $e')),
        );
      }
    }
  }

  Future<void> _restoreAudio(Audio audio) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认恢复'),
        content: Text('确定要恢复《${audio.title}》到初始状态吗？\n\n所有的合并和拆分操作将被撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('恢复'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await widget.database.restoreAudioToOriginal(audio.id);
      
      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('恢复成功')),
          );
          
          // 如果当前正在查看这个音频，重新加载
          if (_selectedAudio?.id == audio.id) {
            await _selectAudio(audio);
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('恢复失败：没有原始数据')),
          );
        }
      }
    }
  }

  Future<void> _deleteAudio(Audio audio) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除《${audio.title}》吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('删除'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await widget.database.deleteAudio(audio.id);
      await _loadAudios();
      
      if (_selectedAudio?.id == audio.id) {
        setState(() {
          _selectedAudio = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedAudio == null) {
      return _buildAudioList();
    } else {
      return _buildSentenceView();
    }
  }

  Widget _buildAudioList() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('音频列表'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: '导入音频',
            onPressed: _showAddAudioDialog,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _audios.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.audio_file,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '还没有音频',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        onPressed: _showAddAudioDialog,
                        icon: const Icon(Icons.add),
                        label: const Text('导入音频 URL'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _audios.length,
                  itemBuilder: (context, index) {
                    final audio = _audios[index];
                    return ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.audio_file),
                      ),
                      title: Text(audio.title),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${audio.createdAt.year}-${audio.createdAt.month.toString().padLeft(2, '0')}-${audio.createdAt.day.toString().padLeft(2, '0')}',
                            style: TextStyle(fontSize: 12),
                          ),
                          Text(
                            audio.audioUrl,
                            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.restore),
                            tooltip: '恢复初始状态',
                            onPressed: () => _restoreAudio(audio),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: '删除',
                            onPressed: () => _deleteAudio(audio),
                          ),
                        ],
                      ),
                      onTap: () => _selectAudio(audio),
                    );
                  },
                ),
    );
  }

  Widget _buildSentenceView() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _selectedAudio = null;
            });
          },
        ),
        title: Text(_selectedAudio!.title),
      ),
      body: SentenceList(
        audioId: _selectedAudio!.id,
        database: widget.database,
        playerController: widget.playerController,
      ),
    );
  }
}


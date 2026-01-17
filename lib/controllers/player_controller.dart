import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart' hide PlayerState;
import 'package:shadowing_trainer/data/database.dart';
import 'package:shadowing_trainer/models/player_state.dart';

class PlayerController extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final AppDatabase _database;

  PlayerState _state = const PlayerState();
  PlayerState get state => _state;

  List<Sentence> _currentSentences = [];
  int? _currentSentenceIndex;

  // 统计数据
  Duration _totalPlayTime = Duration.zero;
  DateTime? _lastPositionUpdate;
  final Set<String> _playedSentenceIds = {};

  Duration get totalPlayTime => _totalPlayTime;
  int get playedSentenceCount => _playedSentenceIds.length;

  PlayerController(this._database) {
    _init();
  }

  void _init() {
    // 监听播放状态
    _audioPlayer.playingStream.listen((playing) {
      _state = _state.copyWith(isPlaying: playing);
      notifyListeners();

      if (playing) {
        _lastPositionUpdate = DateTime.now();
      } else {
        _updateTotalPlayTime();
      }
    });

    // 监听播放位置
    _audioPlayer.positionStream.listen((position) {
      _state = _state.copyWith(currentPosition: position);
      notifyListeners();

      // 更新累计播放时长
      if (_state.isPlaying) {
        _updateTotalPlayTime();
        _lastPositionUpdate = DateTime.now();
      }

      // 处理句子播放完成
      _handleSentencePlayback(position);
    });

    // 监听总时长
    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        _state = _state.copyWith(totalDuration: duration);
        notifyListeners();
      }
    });

    // 监听播放完成
    _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        _handlePlaybackCompleted();
      }
    });
  }

  void _updateTotalPlayTime() {
    if (_lastPositionUpdate != null) {
      final elapsed = DateTime.now().difference(_lastPositionUpdate!);
      _totalPlayTime += elapsed;
    }
  }

  void _handleSentencePlayback(Duration position) {
    if (_state.mode == PlayMode.sentence || _state.mode == PlayMode.sentenceLoop) {
      final sentence = _state.currentSentence;
      if (sentence != null) {
        final positionSeconds = position.inMilliseconds / 1000.0;
        
        // 如果播放超过句子结束时间
        if (positionSeconds >= sentence.end) {
          if (_state.mode == PlayMode.sentenceLoop) {
            // 循环播放当前句子
            _audioPlayer.seek(Duration(milliseconds: (sentence.start * 1000).toInt()));
          } else if (_state.mode == PlayMode.sentence) {
            // 播放下一句
            _playNextSentence();
          }
        }
      }
    }
  }

  void _handlePlaybackCompleted() {
    if (_state.mode == PlayMode.fullAudio) {
      _state = _state.copyWith(isPlaying: false);
      notifyListeners();
    }
  }

  // 加载音频
  Future<void> loadAudio(Audio audio, List<Sentence> sentences) async {
    try {
      _currentSentences = sentences;
      _currentSentenceIndex = null;

      await _audioPlayer.setUrl(audio.audioUrl);
      await _audioPlayer.setSpeed(_state.speed);

      _state = _state.copyWith(
        currentAudio: audio,
        clearSentence: true,
        mode: PlayMode.fullAudio,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading audio: $e');
    }
  }

  // 播放句子
  Future<void> playSentence(Sentence sentence) async {
    try {
      // 记录已播放的句子
      _playedSentenceIds.add(sentence.id);
      
      // 增加播放计数
      await _database.incrementSentencePlayCount(sentence.id);

      // 找到句子索引
      _currentSentenceIndex = _currentSentences.indexWhere((s) => s.id == sentence.id);

      // 如果当前是 fullAudio 模式，不改变模式，否则设置为 sentenceLoop
      final newMode = _state.mode == PlayMode.fullAudio ? PlayMode.fullAudio : PlayMode.sentenceLoop;
      
      _state = _state.copyWith(
        currentSentence: sentence,
        mode: newMode,
      );
      notifyListeners();

      // 跳转到句子开始位置
      await _audioPlayer.seek(Duration(milliseconds: (sentence.start * 1000).toInt()));
      await _audioPlayer.play();
    } catch (e) {
      debugPrint('Error playing sentence: $e');
    }
  }

  // 播放下一句
  Future<void> _playNextSentence() async {
    if (_currentSentenceIndex != null && _currentSentenceIndex! < _currentSentences.length - 1) {
      final nextSentence = _currentSentences[_currentSentenceIndex! + 1];
      await playSentence(nextSentence);
    } else {
      pause();
    }
  }

  // 设置播放模式
  void setMode(PlayMode mode) {
    _state = _state.copyWith(mode: mode);
    notifyListeners();

    // 如果切换到全音频模式，清除当前句子
    if (mode == PlayMode.fullAudio) {
      _state = _state.copyWith(clearSentence: true);
      _currentSentenceIndex = null;
      notifyListeners();
    }
  }

  // 播放/暂停
  Future<void> togglePlayPause() async {
    if (_state.isPlaying) {
      await pause();
    } else {
      await play();
    }
  }

  Future<void> play() async {
    await _audioPlayer.play();
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  // 设置播放速度
  Future<void> setSpeed(double speed) async {
    await _audioPlayer.setSpeed(speed);
    _state = _state.copyWith(speed: speed);
    notifyListeners();
  }

  // Seek
  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  // 重新加载句子列表（在编辑后调用）
  void updateSentences(List<Sentence> sentences) {
    _currentSentences = sentences;
    
    // 如果当前播放的句子被删除，停止播放
    if (_state.currentSentence != null) {
      final stillExists = sentences.any((s) => s.id == _state.currentSentence!.id);
      if (!stillExists) {
        pause();
        _state = _state.copyWith(clearSentence: true);
        _currentSentenceIndex = null;
        notifyListeners();
      }
    }
  }

  // 清理资源
  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}


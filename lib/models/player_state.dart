import 'package:shadowing_trainer/data/database.dart';

enum PlayMode {
  fullAudio,
  sentence,
  sentenceLoop,
}

class PlayerState {
  final Audio? currentAudio;
  final Sentence? currentSentence;
  final PlayMode mode;
  final bool isPlaying;
  final double speed;
  final Duration currentPosition;
  final Duration totalDuration;

  const PlayerState({
    this.currentAudio,
    this.currentSentence,
    this.mode = PlayMode.sentenceLoop,
    this.isPlaying = false,
    this.speed = 1.0,
    this.currentPosition = Duration.zero,
    this.totalDuration = Duration.zero,
  });

  PlayerState copyWith({
    Audio? currentAudio,
    Sentence? currentSentence,
    PlayMode? mode,
    bool? isPlaying,
    double? speed,
    Duration? currentPosition,
    Duration? totalDuration,
    bool clearSentence = false,
  }) {
    return PlayerState(
      currentAudio: currentAudio ?? this.currentAudio,
      currentSentence: clearSentence ? null : (currentSentence ?? this.currentSentence),
      mode: mode ?? this.mode,
      isPlaying: isPlaying ?? this.isPlaying,
      speed: speed ?? this.speed,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
    );
  }
}


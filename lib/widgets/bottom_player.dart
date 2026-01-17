import 'package:flutter/material.dart';
import 'package:shadowing_trainer/controllers/player_controller.dart';
import 'package:shadowing_trainer/models/player_state.dart';

class BottomPlayer extends StatelessWidget {
  final PlayerController controller;

  const BottomPlayer({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final state = controller.state;
        
        if (state.currentAudio == null) {
          return const SizedBox.shrink();
        }

        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 进度条
              _buildProgressBar(state),
              
              // 播放器控制面板
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    // 标题和句子信息
                    _buildInfoSection(state),
                    const SizedBox(height: 12),
                    
                    // 播放控制按钮
                    _buildControls(state, context),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressBar(PlayerState state) {
    final progress = state.totalDuration.inMilliseconds > 0
        ? state.currentPosition.inMilliseconds / state.totalDuration.inMilliseconds
        : 0.0;

    return SliderTheme(
      data: SliderThemeData(
        trackHeight: 2,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
      ),
      child: Slider(
        value: progress.clamp(0.0, 1.0),
        onChanged: (value) {
          final position = Duration(
            milliseconds: (value * state.totalDuration.inMilliseconds).toInt(),
          );
          controller.seek(position);
        },
      ),
    );
  }

  Widget _buildInfoSection(PlayerState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          state.currentAudio?.title ?? 'Unknown',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        if (state.currentSentence != null)
          Text(
            state.currentSentence!.hidden
                ? '••••••••'
                : state.currentSentence!.sentenceText,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }

  Widget _buildControls(PlayerState state, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 播放模式
        _buildPlayModeButton(state, context),
        
        // 播放/暂停
        IconButton(
          icon: Icon(
            state.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
            size: 48,
          ),
          onPressed: controller.togglePlayPause,
        ),
        
        // 播放速度
        _buildSpeedButton(state, context),
      ],
    );
  }

  Widget _buildPlayModeButton(PlayerState state, BuildContext context) {
    IconData icon;
    String label;
    
    switch (state.mode) {
      case PlayMode.fullAudio:
        icon = Icons.queue_music;
        label = 'Full';
        break;
      case PlayMode.sentence:
        icon = Icons.skip_next;
        label = 'Next';
        break;
      case PlayMode.sentenceLoop:
        icon = Icons.repeat_one;
        label = 'Loop';
        break;
    }

    return InkWell(
      onTap: () => _showPlayModeMenu(context, state),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeedButton(PlayerState state, BuildContext context) {
    return InkWell(
      onTap: () => _showSpeedMenu(context, state),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Icon(Icons.speed, size: 24),
            const SizedBox(height: 2),
            Text(
              '${state.speed}x',
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  void _showPlayModeMenu(BuildContext context, PlayerState state) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.queue_music),
              title: const Text('Full Audio'),
              trailing: state.mode == PlayMode.fullAudio
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                controller.setMode(PlayMode.fullAudio);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.skip_next),
              title: const Text('Sentence (Next)'),
              trailing: state.mode == PlayMode.sentence
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                controller.setMode(PlayMode.sentence);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.repeat_one),
              title: const Text('Sentence Loop'),
              trailing: state.mode == PlayMode.sentenceLoop
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                controller.setMode(PlayMode.sentenceLoop);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSpeedMenu(BuildContext context, PlayerState state) {
    final speeds = [0.5, 0.8, 1.0, 1.2, 1.5, 2.0];
    
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: speeds.map((speed) {
            return ListTile(
              title: Text('${speed}x'),
              trailing: state.speed == speed ? const Icon(Icons.check) : null,
              onTap: () {
                controller.setSpeed(speed);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

